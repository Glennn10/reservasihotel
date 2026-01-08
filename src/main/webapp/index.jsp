<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grand Luxe Elite | The Pinnacle of Luxury</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;1,400&family=Plus+Jakarta+Sans:wght@200;300;400;600;700&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Plus Jakarta Sans', 'sans-serif'],
                        serif: ['Playfair Display', 'serif'],
                    }
                }
            }
        }
    </script>
    <style>
        .parallax {
            background-attachment: fixed;
            background-position: center;
            background-repeat: no-repeat;
            background-size: cover;
        }
        .reveal { opacity: 0; transform: translateY(30px); transition: all 1s ease-out; }
        .reveal.active { opacity: 1; transform: translateY(0); }
        .gold-line { height: 1px; background: linear-gradient(to right, transparent, #D4AF37, transparent); }
    </style>
</head>
<body class="bg-[#faf9f6] text-[#1a1a1a] scroll-smooth">

    <div class="bg-[#0f172a] text-white py-2 px-10 text-[10px] flex justify-between tracking-[0.2em] uppercase">
        <span>Jakarta ? Bali ? Paris ? Dubai</span>
        <div class="flex gap-6">
            <a href="#" class="hover:text-gold transition text-[#D4AF37]">Member Rewards</a>
            <a href="#">Support</a>
        </div>
    </div>

    <nav class="sticky top-0 z-50 bg-white/90 backdrop-blur-xl border-b border-stone-200 py-6 px-10 flex justify-between items-center transition-all duration-500">
        <div class="flex items-center gap-12">
            <div class="font-serif text-3xl font-bold tracking-tighter italic">Grand<span class="text-[#D4AF37]">Luxe</span></div>
            <div class="hidden lg:flex space-x-8 text-[11px] font-bold uppercase tracking-[0.2em] text-stone-500">
                <a href="#about" class="hover:text-[#D4AF37] transition">The Legacy</a>
                <a href="#rooms" class="hover:text-[#D4AF37] transition">Suites</a>
                <a href="#experience" class="hover:text-[#D4AF37] transition">Experience</a>
                <a href="#dining" class="hover:text-[#D4AF37] transition">Dining</a>
            </div>
        </div>
        <div class="flex items-center space-x-8">
            <a href="pages/login.jsp" class="text-[11px] font-bold uppercase tracking-widest border-b border-stone-800">Sign In</a>
            <a href="pages/register.jsp" class="bg-[#1a1a1a] text-white px-10 py-4 text-[11px] font-bold uppercase tracking-[0.2em] hover:bg-[#D4AF37] transition duration-500 shadow-2xl">Book A Stay</a>
        </div>
    </nav>

    <section class="relative h-[95vh] flex items-center justify-center overflow-hidden">
        <div class="absolute inset-0 z-0 scale-105">
            <img src="https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=2070&auto=format&fit=crop" class="w-full h-full object-cover brightness-75" alt="Hero">
        </div>
        <div class="relative z-10 text-center text-white px-4 max-w-4xl">
            <h2 class="font-light italic text-2xl mb-4 tracking-widest reveal">Welcome to the Extraordinary</h2>
            <h1 class="font-serif text-6xl md:text-9xl mb-8 leading-tight reveal">Timeless <br> Majesty.</h1>
            <p class="text-lg md:text-xl font-light mb-12 tracking-wide text-stone-200 reveal">Dimana setiap detail dirancang untuk melampaui imajinasi Anda tentang kemewahan.</p>
            <div class="reveal">
                <a href="#rooms" class="inline-block px-12 py-5 border border-white hover:bg-white hover:text-stone-900 transition duration-700 uppercase text-xs font-bold tracking-[0.3em]">Explore Collection</a>
            </div>
        </div>
        <div class="absolute bottom-10 left-1/2 -translate-x-1/2 animate-bounce">
            <div class="w-[1px] h-20 bg-white/50 mx-auto"></div>
        </div>
    </section>

    <section id="about" class="py-32 px-10 md:px-40 text-center bg-white">
        <div class="max-w-3xl mx-auto space-y-8">
            <span class="text-[#D4AF37] uppercase tracking-[0.4em] text-xs font-bold">Since 1924</span>
            <h2 class="font-serif text-4xl md:text-5xl leading-snug italic">"Kemewahan bukanlah tentang apa yang Anda lihat, melainkan tentang bagaimana perasaan Anda."</h2>
            <div class="gold-line w-40 mx-auto"></div>
            <p class="text-stone-500 leading-[2] font-light">Selama satu abad, Grand Luxe telah menjadi tempat bernaung bagi para aristokrat, pemimpin dunia, dan penikmat seni. Kami tidak hanya menawarkan kamar, kami menawarkan warisan pelayanan yang tak tertandingi di jantung kota.</p>
        </div>
    </section>

    <section id="rooms" class="py-24 bg-[#faf9f6]">
        <div class="px-10 mb-16 flex flex-col md:flex-row md:items-end justify-between gap-6">
            <div>
                <h2 class="font-serif text-5xl mb-4">The Suites</h2>
                <p class="text-stone-400 tracking-widest uppercase text-xs font-bold">Curated Sanctuary for the Elite</p>
            </div>
            <div class="flex gap-4">
                <button class="p-4 border border-stone-200 hover:bg-stone-900 hover:text-white transition">Prev</button>
                <button class="p-4 border border-stone-200 hover:bg-stone-900 hover:text-white transition">Next</button>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-[2px] bg-stone-200 border-y border-stone-200">
            
            <div class="group relative bg-white overflow-hidden p-8 hover:bg-[#1a1a1a] transition duration-700">
                <div class="aspect-[4/5] overflow-hidden mb-8">
                    <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?q=80&w=800&auto=format&fit=crop" class="w-full h-full object-cover group-hover:scale-110 transition duration-1000 grayscale group-hover:grayscale-0" alt="Ocean">
                </div>
                <div class="flex justify-between items-end mb-4 group-hover:text-white transition">
                    <div>
                        <span class="text-[10px] uppercase tracking-widest text-[#D4AF37] mb-2 block font-bold">Recommended for Couples</span>
                        <h3 class="font-serif text-3xl italic">Ocean Silk Suite</h3>
                    </div>
                    <p class="font-serif text-xl">IDR 4.2M<span class="text-xs italic opacity-50">/night</span></p>
                </div>
                <div class="h-[1px] w-full bg-stone-100 group-hover:bg-stone-800 my-6"></div>
                <div class="flex justify-between text-[10px] uppercase tracking-widest group-hover:text-stone-400 transition">
                    <span>95 m�</span>
                    <span>King Terrace</span>
                    <span class="text-[#D4AF37] font-bold">5.0 Rating</span>
                </div>
            </div>

            <div class="group relative bg-white overflow-hidden p-8 hover:bg-[#1a1a1a] transition duration-700">
                <div class="aspect-[4/5] overflow-hidden mb-8">
                    <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=800&auto=format&fit=crop" class="w-full h-full object-cover group-hover:scale-110 transition duration-1000 grayscale group-hover:grayscale-0" alt="President">
                    <div class="absolute top-12 left-12 bg-[#D4AF37] text-white px-4 py-1 text-[10px] font-bold uppercase tracking-widest">Reserved</div>
                </div>
                <div class="flex justify-between items-end mb-4 group-hover:text-white transition">
                    <div>
                        <span class="text-[10px] uppercase tracking-widest text-[#D4AF37] mb-2 block font-bold">Flash Sale 20%</span>
                        <h3 class="font-serif text-3xl italic">Presidential Loft</h3>
                    </div>
                    <p class="font-serif text-xl">IDR 8.5M</p>
                </div>
                <div class="h-[1px] w-full bg-stone-100 group-hover:bg-stone-800 my-6"></div>
                <div class="flex justify-between text-[10px] uppercase tracking-widest group-hover:text-stone-400 transition">
                    <span>240 m�</span>
                    <span>Private Pool</span>
                    <span class="text-[#D4AF37] font-bold italic">Promo Apply</span>
                </div>
            </div>

            <div class="group relative bg-white overflow-hidden p-8 hover:bg-[#1a1a1a] transition duration-700">
                <div class="aspect-[4/5] overflow-hidden mb-8">
                    <img src="https://images.unsplash.com/photo-1618773928121-c32242e63f39?q=80&w=800&auto=format&fit=crop" class="w-full h-full object-cover group-hover:scale-110 transition duration-1000 grayscale group-hover:grayscale-0" alt="Garden">
                </div>
                <div class="flex justify-between items-end mb-4 group-hover:text-white transition">
                    <div>
                        <span class="text-[10px] uppercase tracking-widest text-stone-400 mb-2 block font-bold">Nature Inspired</span>
                        <h3 class="font-serif text-3xl italic">Zen Garden Villa</h3>
                    </div>
                    <p class="font-serif text-xl">IDR 3.1M</p>
                </div>
                <div class="h-[1px] w-full bg-stone-100 group-hover:bg-stone-800 my-6"></div>
                <div class="flex justify-between text-[10px] uppercase tracking-widest group-hover:text-stone-400 transition">
                    <span>110 m�</span>
                    <span>Open Bath</span>
                    <span class="text-[#D4AF37] font-bold">4.9 Rating</span>
                </div>
            </div>

            <div class="group relative bg-white overflow-hidden p-8 hover:bg-[#1a1a1a] transition duration-700">
                <div class="aspect-[4/5] overflow-hidden mb-8">
                    <img src="https://images.unsplash.com/photo-1591088398332-8a7791972843?q=80&w=800&auto=format&fit=crop" class="w-full h-full object-cover group-hover:scale-110 transition duration-1000 grayscale group-hover:grayscale-0" alt="Sky">
                </div>
                <div class="flex justify-between items-end mb-4 group-hover:text-white transition">
                    <div><h3 class="font-serif text-3xl italic">Sky Penthouse</h3></div>
                    <p class="font-serif text-xl text-stone-400 line-through text-xs">IDR 12M</p>
                    <p class="font-serif text-xl">IDR 9.5M</p>
                </div>
                <div class="h-[1px] w-full bg-stone-100 group-hover:bg-stone-800 my-6"></div>
                <div class="flex justify-between text-[10px] uppercase tracking-widest group-hover:text-stone-400 transition">
                    <span>300 m�</span>
                    <span>Heliport Access</span>
                    <span class="text-[#D4AF37] font-bold italic">Top Choice</span>
                </div>
            </div>

            <div class="group relative bg-white overflow-hidden p-8 hover:bg-[#1a1a1a] transition duration-700">
                <div class="aspect-[4/5] overflow-hidden mb-8">
                    <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=800&auto=format&fit=crop" class="w-full h-full object-cover group-hover:scale-110 transition duration-1000 grayscale group-hover:grayscale-0" alt="Classic">
                </div>
                <div class="flex justify-between items-end mb-4 group-hover:text-white transition">
                    <div><h3 class="font-serif text-3xl italic">Honeymoon Suite</h3></div>
                    <p class="font-serif text-xl text-[#D4AF37]">IDR 5.2M</p>
                </div>
                <div class="h-[1px] w-full bg-stone-100 group-hover:bg-stone-800 my-6"></div>
                <div class="flex justify-between text-[10px] uppercase tracking-widest group-hover:text-stone-400 transition">
                    <span>80 m�</span>
                    <span>Jacuzzi</span>
                    <span class="text-[#D4AF37] font-bold">?????</span>
                </div>
            </div>

            <div class="group relative bg-white overflow-hidden p-8 hover:bg-[#1a1a1a] transition duration-700">
                <div class="aspect-[4/5] overflow-hidden mb-8">
                    <img src="https://images.unsplash.com/photo-1631049307264-da0ec9d70304?q=80&w=800&auto=format&fit=crop" class="w-full h-full object-cover group-hover:scale-110 transition duration-1000 grayscale group-hover:grayscale-0" alt="Modern">
                </div>
                <div class="flex justify-between items-end mb-4 group-hover:text-white transition">
                    <div><h3 class="font-serif text-3xl italic">Library Suite</h3></div>
                    <p class="font-serif text-xl">IDR 3.8M</p>
                </div>
                <div class="h-[1px] w-full bg-stone-100 group-hover:bg-stone-800 my-6"></div>
                <div class="flex justify-between text-[10px] uppercase tracking-widest group-hover:text-stone-400 transition">
                    <span>120 m�</span>
                    <span>Reading Nook</span>
                    <span class="text-[#D4AF37] font-bold italic">New</span>
                </div>
            </div>
        </div>
    </section>

    <section id="dining" class="py-32 px-10 bg-white grid grid-cols-1 lg:grid-cols-2 gap-20 items-center">
        <div class="relative">
            <div class="absolute -top-10 -left-10 w-60 h-60 bg-[#D4AF37]/10 -z-10 rounded-full"></div>
            <img src="https://img-highend.okezone.com/okz/900/pictureArticle/images_48Y7NvY7_Kml477.JPG" class="w-full h-[600px] object-cover shadow-2xl" alt="Chef">
        </div>
        <div class="space-y-10">
            <span class="text-[#D4AF37] uppercase tracking-[0.4em] text-xs font-bold">Gastronomy</span>
            <h2 class="font-serif text-6xl leading-tight italic">Cita Rasa Tanpa Batas.</h2>
            <p class="text-stone-500 font-light leading-relaxed">Nikmati hidangan dari koki berbintang Michelin yang mengolah bahan organik lokal menjadi mahakarya kuliner di <strong>The Golden Table</strong>.</p>
            <div class="flex gap-12 border-t border-stone-100 pt-10">
                <div>
                    <h4 class="font-bold text-2xl">03</h4>
                    <p class="text-[10px] uppercase tracking-widest text-stone-400">Signature Restaurants</p>
                </div>
                <div>
                    <h4 class="font-bold text-2xl">12</h4>
                    <p class="text-[10px] uppercase tracking-widest text-stone-400">Awarded Sommelier</p>
                </div>
            </div>
            <a href="#" class="inline-block text-[11px] font-bold uppercase tracking-widest border-b-2 border-[#D4AF37] pb-2">Discover Dining</a>
        </div>
    </section>

    <section class="parallax h-[600px] relative flex items-center justify-center text-white" style="background-image: url('https://images.unsplash.com/photo-1540555700478-4be289fbecef?q=80&w=1920&auto=format&fit=crop');">
        <div class="absolute inset-0 bg-[#0f172a]/40"></div>
        <div class="relative text-center space-y-6 reveal">
            <h2 class="font-serif text-5xl italic">Serenity and Soul</h2>
            <p class="max-w-xl mx-auto font-light">Lupakan kebisingan dunia. Pusat kebugaran dan spa kami menawarkan ketenangan absolut dengan perawatan tradisional terbaik Asia.</p>
            <button class="bg-white text-stone-900 px-12 py-4 text-xs font-bold uppercase tracking-widest hover:bg-[#D4AF37] hover:text-white transition duration-500">Book Spa Treatment</button>
        </div>
    </section>

    <footer class="bg-[#0f172a] text-white pt-32 pb-10 px-10">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-20 border-b border-stone-800 pb-20 mb-10">
            <div class="col-span-1 md:col-span-1">
                <div class="font-serif text-4xl font-bold italic mb-8">Grand<span class="text-[#D4AF37]">Luxe</span></div>
                <p class="text-stone-400 font-light leading-relaxed italic text-sm">"The only way to experience heaven before time."</p>
            </div>
            <div>
                <h5 class="text-[#D4AF37] uppercase tracking-widest text-xs font-bold mb-8">Contact Us</h5>
                <ul class="space-y-4 text-sm font-light text-stone-400">
                    <li>P: +62 21 888 999</li>
                    <li>E: concierge@grandluxe.com</li>
                    <li>A: Jl. Kemewahan No. 1, Jakarta</li>
                </ul>
            </div>
            <div>
                <h5 class="text-[#D4AF37] uppercase tracking-widest text-xs font-bold mb-8">Quick Links</h5>
                <ul class="space-y-4 text-sm font-light text-stone-400 uppercase tracking-tighter">
                    <li><a href="#" class="hover:text-white transition">Gallery</a></li>
                    <li><a href="#" class="hover:text-white transition">Career</a></li>
                    <li><a href="#" class="hover:text-white transition">Press Release</a></li>
                </ul>
            </div>
            <div>
                <h5 class="text-[#D4AF37] uppercase tracking-widest text-xs font-bold mb-8">Newsletter</h5>
                <div class="border-b border-stone-700 py-2 flex justify-between">
                    <input type="email" placeholder="Your Email" class="bg-transparent border-none focus:outline-none text-xs w-full italic">
                    <button class="text-xs uppercase font-bold tracking-widest">Join</button>
                </div>
            </div>
        </div>
        <div class="flex flex-col md:flex-row justify-between items-center text-[10px] text-stone-600 tracking-[0.3em] uppercase">
            <p>� 2024 Grand Luxe Hospitality Group. All rights reserved.</p>
            <div class="flex gap-10 mt-6 md:mt-0">
                <a href="#">Privacy Policy</a>
                <a href="#">Terms & Conditions</a>
            </div>
        </div>
    </footer>

    <script>
        // Simple Scroll Reveal Animation
        window.addEventListener('scroll', () => {
            const reveals = document.querySelectorAll('.reveal');
            reveals.forEach(reveal => {
                const windowHeight = window.innerHeight;
                const revealTop = reveal.getBoundingClientRect().top;
                const revealPoint = 150;
                if (revealTop < windowHeight - revealPoint) {
                    reveal.classList.add('active');
                }
            });
        });

        window.dispatchEvent(new Event('scroll'));
    </script>
</body>
</html>