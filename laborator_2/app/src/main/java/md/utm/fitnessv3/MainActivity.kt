package md.utm.fitnessv3

import android.os.Bundle
import android.content.pm.ActivityInfo
import android.view.WindowManager
import androidx.activity.compose.BackHandler
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.background
import androidx.compose.foundation.Image
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.layout.wrapContentWidth
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material.icons.filled.Bolt
import androidx.compose.material.icons.filled.FitnessCenter
import androidx.compose.material.icons.filled.NotificationsNone
import androidx.compose.material.icons.filled.Star
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

private val Green = Color(0xFF20C66B)
private val Ink = Color(0xFF111219)
private val SoftGray = Color(0xFFF5F6F7)
private val Muted = Color(0xFF8D9299)

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_PORTRAIT
        window.setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN)
        @Suppress("DEPRECATION")
        window.decorView.systemUiVisibility = (android.view.View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or android.view.View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY)
        setContent { FitnessApp() }
    }
}

@Composable
private fun FitnessApp() {
    var detail by remember { mutableStateOf(false) }
    BackHandler(enabled = detail) { detail = false }
    MaterialTheme {
        Surface(modifier = Modifier.fillMaxSize(), color = Color.White) {
            BoxWithConstraints(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                val ratio = if (detail) 375f / 812f else 375f / 750f
                val canvasWidth = minOf(maxWidth, maxHeight * ratio)
                BoxWithConstraints(Modifier.width(canvasWidth).aspectRatio(ratio)) {
                    val unit = maxWidth / 375
                    Image(painterResource(if (detail) R.drawable.figma_detail else R.drawable.figma_home),
                        contentDescription = if (detail) "Mid City Gym Training" else "Fitness home",
                        contentScale = ContentScale.FillBounds, modifier = Modifier.fillMaxSize())
                    if (detail) {
                        Box(Modifier.offset(x = unit * 16, y = unit * 55).size(unit * 52).clickable { detail = false })
                    } else {
                        Box(Modifier.offset(x = unit * 24, y = unit * 292).width(unit * 295).height(unit * 145).clickable { detail = true })
                    }
                }
            }
        }
    }
}

@Composable
private fun FitnessHome(onOpenGym: () -> Unit) {
    Column(
        modifier = Modifier.fillMaxSize().padding(horizontal = 20.dp),
        verticalArrangement = Arrangement.spacedBy(0.dp)
    ) {
        Spacer(Modifier.height(46.dp))
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text("Friday, 20 May", color = Muted, fontSize = 12.sp)
                Spacer(Modifier.height(4.dp))
                Text("Good Morning", color = Ink, fontWeight = FontWeight.Bold, fontSize = 20.sp)
            }
            Box(Modifier.size(42.dp).clip(CircleShape).border(1.dp, Color(0xFFE9EAEC), CircleShape), contentAlignment = Alignment.Center) {
                Icon(Icons.Default.NotificationsNone, null, tint = Ink, modifier = Modifier.size(20.dp))
            }
        }
        Spacer(Modifier.height(22.dp))
        ChallengeCard()
        Spacer(Modifier.height(20.dp))
        SectionHeader("Featured Plan", "See All")
        Spacer(Modifier.height(14.dp))
        FeaturedCard(onOpenGym)
        Spacer(Modifier.height(20.dp))
        SectionHeader("Workout Programs", "See All")
        Spacer(Modifier.height(12.dp))
        FilterChips()
        Spacer(Modifier.height(14.dp))
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            WorkoutTile("Yoga", "210 kcal", "20 min", Color(0xFF3A3B3C), Modifier.weight(1f))
            WorkoutTile("Arm\nStrengthening", "210 kcal", "20 min", Color(0xFF45594D), Modifier.weight(1f))
        }
        Spacer(Modifier.weight(1f))
        Text("Tap a plan to see gym details", color = Muted, fontSize = 12.sp, modifier = Modifier.align(Alignment.CenterHorizontally).padding(bottom = 16.dp))
    }
}

@Composable
private fun ChallengeCard() {
    Row(
        modifier = Modifier.fillMaxWidth().height(76.dp).clip(RoundedCornerShape(12.dp)).background(Ink).padding(16.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Column(Modifier.weight(1f)) {
            Text("Today's Challenge", color = Color(0xFFA8ACB1), fontSize = 11.sp)
            Spacer(Modifier.height(5.dp))
            Text("Running", color = Color.White, fontWeight = FontWeight.Bold, fontSize = 16.sp)
        }
        ProgressCircle()
    }
}

@Composable
private fun ProgressCircle() {
    Box(
        Modifier.size(42.dp).drawBehind {
            drawCircle(Color(0xFF323641), style = Stroke(4.dp.toPx()))
            drawArc(Green, -90f, 270f, false, style = Stroke(4.dp.toPx()))
        }, contentAlignment = Alignment.Center
    ) { Text("15/20", color = Color.White, fontSize = 9.sp, fontWeight = FontWeight.Bold) }
}

@Composable
private fun SectionHeader(title: String, action: String) = Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
    Text(title, color = Ink, fontWeight = FontWeight.Bold, fontSize = 16.sp, modifier = Modifier.weight(1f))
    Text(action, color = Green, fontWeight = FontWeight.SemiBold, fontSize = 12.sp)
}

@Composable
private fun FeaturedCard(onOpenGym: () -> Unit) {
    Box(
        modifier = Modifier.fillMaxWidth().height(104.dp).clip(RoundedCornerShape(12.dp))
            .background(Brush.horizontalGradient(listOf(Color(0xFF12151B), Color(0xFF242B35), Color(0xFF12151B))))
            .clickable(onClick = onOpenGym)
            .padding(15.dp)
    ) {
        Column(Modifier.align(Alignment.TopStart)) {
            Text("Massive Upper Body", color = Color.White, fontWeight = FontWeight.Bold, fontSize = 16.sp)
            Spacer(Modifier.height(8.dp))
            Text("♨ 5 week   •   4/week", color = Color(0xFFD7D9DE), fontSize = 10.sp)
            Spacer(Modifier.height(13.dp))
            Pill("Start Now", Green, Color.White)
        }
        Icon(Icons.Default.FitnessCenter, null, tint = Color(0xFF5E6673), modifier = Modifier.align(Alignment.CenterEnd).size(62.dp))
    }
}

@Composable
private fun FilterChips() {
    Row(Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        Pill("All Type", Green, Color.White)
        listOf("Pilates", "Cardio", "Boxing", "Yoga").forEach { Pill(it, Color.White, Muted, true) }
    }
}

@Composable
private fun Pill(text: String, color: Color, textColor: Color, outlined: Boolean = false) {
    Text(text, color = textColor, fontSize = 11.sp, fontWeight = FontWeight.Medium,
        modifier = Modifier.clip(RoundedCornerShape(7.dp)).background(color)
            .then(if (outlined) Modifier.border(1.dp, Color(0xFFE4E6E9), RoundedCornerShape(7.dp)) else Modifier)
            .padding(horizontal = 12.dp, vertical = 7.dp))
}

@Composable
private fun WorkoutTile(title: String, kcal: String, duration: String, color: Color, modifier: Modifier = Modifier) {
    Box(modifier.height(132.dp).clip(RoundedCornerShape(10.dp)).background(color).padding(12.dp)) {
        Icon(Icons.Default.Bolt, null, tint = Color(0x66FFFFFF), modifier = Modifier.align(Alignment.TopEnd).size(40.dp))
        Column(Modifier.align(Alignment.BottomStart)) {
            Text(title, color = Color.White, fontWeight = FontWeight.Bold, fontSize = 14.sp)
            Spacer(Modifier.height(4.dp))
            Text("♨ $kcal   ◷ $duration", color = Color(0xFFE5E7E9), fontSize = 9.sp)
        }
    }
}

@Composable
private fun GymDetails(onBack: () -> Unit) {
    Column(Modifier.fillMaxSize()) {
        Box(
            Modifier.fillMaxWidth().height(380.dp)
                .background(Brush.verticalGradient(listOf(Color(0xFF263B45), Color(0xFF11171A))))
                .padding(top = 48.dp, start = 20.dp)
        ) {
            Image(painterResource(R.drawable.gym), contentDescription = null, contentScale = ContentScale.Crop, modifier = Modifier.matchParentSize())
            Box(Modifier.size(42.dp).clip(CircleShape).background(Color(0x55FFFFFF)).clickable(onClick = onBack), contentAlignment = Alignment.Center) {
                Icon(Icons.Default.ArrowBack, null, tint = Color.White)
            }
        }
        Column(Modifier.padding(horizontal = 20.dp).padding(top = 18.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Icon(Icons.Default.Star, null, tint = Color(0xFFFFC144), modifier = Modifier.size(15.dp))
                Text(" 4.5 (1,232 reviews)", color = Muted, fontSize = 12.sp)
            }
            Spacer(Modifier.height(10.dp))
            Text("Mid City Gym Training", color = Ink, fontWeight = FontWeight.Bold, fontSize = 22.sp)
            Spacer(Modifier.height(7.dp))
            Text("California, New York", color = Muted, fontSize = 12.sp)
            Spacer(Modifier.height(14.dp))
            Text("Lorem ipsum dolor sit amet consectetur. Blandit vitae aliquet eros arcu quam sollicitudin. Duis non eu hac gravida venenatis.", color = Muted, fontSize = 12.sp, lineHeight = 18.sp)
            Spacer(Modifier.height(16.dp))
            Text("Amenities", color = Ink, fontWeight = FontWeight.Bold, fontSize = 15.sp)
            Spacer(Modifier.height(12.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Amenity("▱  Showers", Modifier.weight(1f)); Amenity("▤  Lockers", Modifier.weight(1f))
            }
        }
        Spacer(Modifier.weight(1f))
        Row(Modifier.fillMaxWidth().padding(20.dp), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text("Total", color = Muted, fontSize = 11.sp)
                Text("$69.00 /week", color = Ink, fontWeight = FontWeight.Bold, fontSize = 16.sp)
            }
            Button(onClick = {}, colors = ButtonDefaults.buttonColors(containerColor = Green), shape = RoundedCornerShape(8.dp), contentPadding = PaddingValues(horizontal = 34.dp, vertical = 13.dp)) {
                Text("Reserve", color = Color.White, fontWeight = FontWeight.Bold)
            }
        }
    }
}

@Composable
private fun Amenity(text: String, modifier: Modifier) = Text(text, color = Muted, fontSize = 12.sp, modifier = modifier.clip(RoundedCornerShape(8.dp)).background(SoftGray).padding(13.dp), maxLines = 1, overflow = TextOverflow.Ellipsis)
