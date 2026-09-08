#import "chicv.typ": *;

#let resume = {
    let months = (
        "Jan",
        "Feb",
        "Mar",
        "Apr",
        "May",
        "Jun",
        "Jul",
        "Aug",
        "Sep",
        "Oct",
        "Nov",
        "Dec",
    )
    let translate-date(month, year) = [#months.at(month - 1), #year]
    let current = [Present]

    // Education
    let edu = {
        let cgpa = 9.28
        let cit-date = [#translate-date(10, 2022) -- #current]
        cventry(
            tl: [ *Coimbatore Institute of Technology*, Coimbatore, India ],
            tr: cit-date,
            bl: [ _Master of Science in Software Systems_ ],
            br: [CGPA: *#cgpa/10* ( upto 8th sem )],
        )[]

        let ssv-date = [#translate-date(6, 2020) -- #translate-date(5, 2022)]
        cventry(
            tl: [*Sri Sowdeswari Vidyalaya Matriculation Higher Secondary School*, CBE, India ],
            tr: ssv-date,
            bl: [_High School_],
            br: [_10th grade:_ *87%*, _12th grade:_ *92.67%*],
        )[]
    }

    // Experience
    let experience = {
        let kla-summer-date = [#translate-date(05, 2026) -- #translate-date(07, 2026)]
        cventry(
            tl: [ *KLA Corporation* ],
            tr: kla-summer-date,
            bl: [ _Software Engineer Intern_ ],
            br: [ _Chennai, India_ ],
        )[
            - Engineered a *visualization dashboard* with a custom *JSON DSL query engine* that validates user-defined fields and compiles queries into *T-SQL*, reducing ad-hoc reporting time for internal teams.
            - Automated daily activity reporting by building a custom *SKILL package* integrated with *Devin*, streamlining manual reporting workflows.
        ]
        let kla-date = [#translate-date(05, 2025) -- #translate-date(11, 2025)]
        cventry(
            tl: [ *KLA Corporation* ],
            tr: kla-date,
            bl: [ _Software Engineer Intern_ ],
            br: [ _Chennai, India_ ],
        )[
            - Led development of an *AI agent* with custom *MCP server* replacing legacy chatbot infrastructure, scaling from 4 basic functions to comprehensive autonomous system.
            - *Accelerated developer productivity by 70%*, transforming *15-minutes-long* manual analysis into automated *30-seconds* intelligent summaries.
            - Achieved *80%+* query resolution rate through iterative tool implementation, significantly *reducing* developer dependency on *manual information gathering*.
            - Led infrastructure setup and optimization for model inference pipelines, successfully deploying solutions within constrained memory and compute limitations.
        ]
    }

    let contributions = {
        let melinia-date = [#translate-date(01, 2026) -- #translate-date(
                02,
                2026,
            )]
        cventry(
            tl: [
                *Melinia'26*
                #iconlink(
                    "https://melinia.in",
                    label: "",
                    icon: arrow-up-right,
                )
                #iconlink(
                    "https://github.com/Melinia-CIT/melinia-26",
                    label: "",
                    icon: github,
                )
            ],
            tr: melinia-date,
            bl: [ _Technical Lead_ ],
        )[
            // - Led a team of *6* to design and deliver the *end-to-end tech infrastructure* for *Melinia'26*, including full system architecture and deployment *from scratch*.
            // - Developed a *QR-based check-in system* enabling *instant team-wide entry*, significantly improving *on-ground operational efficiency*.
            // - Architected and developed the event website (*Userland + Outreach*), owning the complete *Outreach flow* for a seamless participant experience.
            // - Built and deployed *scalable backend systems* with *secure authentication*, *CI/CD pipelines*, and *mail servers (Mailcow)* on *Hetzner VPS*, handling *1000+ users* during the event.
            - Led a team of *6* to architect and ship the *end-to-end infrastructure* for *Melinia'26*, owning backend and production ops.
            - Deployed a *load-balanced backend* of *4 API instances* behind a *Caddy reverse proxy*, orchestrated via *Docker Compose*, serving *1000+ concurrent users*.
            - Built the *TypeScript/Hono REST API* on *PostgreSQL* and *Redis*, with *BullMQ* workers and *AWS SES* email.
            - Set up *CI/CD* (*GitHub Actions*) and an *observability stack* (*Prometheus, Grafana, Alertmanager*) for automated deploys and monitoring.
        ]
    }

    // Projects
    let rez-mcp = {
        cventry(
            tl: [ *REZ* | _Python, gofastmcp, FastAPI, BeautifulSoup_],
            tr: iconlink(
                "https://github.com/kottesh/rez-mcp",
                label: "kottesh/rez-mcp",
                icon: github,
            ),
        )[
            - Built an *MCP server* for the CIT results portal, with tools for retrieving *student profiles, results, hall tickets, and PDFs*.
            - Fetched portal pages with *httpx* and parsed HTML using *BeautifulSoup* to return structured data.
            - Secured student sessions using *HMAC-signed tokens* for authenticated portal access.
        ]
    }

    let bitdb = {
        cventry(
            tl: [ *BITDB* | _Rust, crc32fast, clap_ (AI) ],
            tr: iconlink(
                "https://github.com/kottesh/bitdb",
                label: "kottesh/bitdb",
                icon: github,
            ),
        )[
            - Built a *Bitcask-style KV store* in *Rust* with append-only segments, KeyDir indexing, *O(1) reads*, and tombstone deletes.
            - Designed *CRC32-validated records* and hint files for fast rebuilds with corrupted/truncated write handling.
            - Implemented *crash-safe compaction* that rewrites live keys through a temporary file-set and removes stale records.
        ]
    }

    let riff = {
        cventry(
            tl: [
                *RIFF*#iconlink("https://riff.kottesh.xyz", label: none, icon: arrow-up-right, size: 0.9em)| _React.js, Tailwind CSS, Express, Prisma ORM, MongoDB_
            ],
            tr: iconlink(
                "https://github.com/kottesh/riff",
                label: "kottesh/riff",
                icon: github,
            ),
        )[
            - A Music Streaming App that supports smooth audio streaming with features to browse, search, and play music.
            - Implemented a fully compatible player with the queuing functionality.
            - Created a custom API backend #iconlink("https://github.com/kottesh/riff-api", label: none, icon: arrow-up-right, size: 0.9em)~for serving the content to the site.
            - Utilizes _Firebase_ bucket storage for audio files and _Cloudinary_ for image assets.
        ]
    }

    let chips = {
        cventry(
            tl: [ *CHIPS* | _C++, SDL 2, CMake_ ],
            tr: iconlink(
                "https://github.com/kottesh/chips",
                label: "kottesh/chips",
                icon: github,
            ),
        )[
            - Implemented a fully spec-compliant *CHIP-8 interpreter* in *C++* with *SDL2* rendering, supporting all original opcodes and platform quirks for legacy ROM compatibility.
            - Recreated the original platform's *64x32 monochrome display* and input behavior with a portable *CMake* build.
        ]
    }

    let rez = {
        cventry(
            tl: [ *REZ* #iconlink("https://rez.kotsh.tech", label: none, icon: arrow-up-right)~ | _Python, Flask, Marshmallow, JWT, Redis_],
            tr: iconlink(
                "https://github.com/kottesh/rez",
                label: "kottesh/rez",
                icon: github,
            ),
        )[
            - Developed a REST API wrapper for the CIT student portal.
            - Implemented secure authentication using JSON Web Tokens (JWT), replacing vulnerable cookie-based authentication.
            - Students can now try out or consume this api in their apps to download the halltickets and semester exam results.
        ]
    }

    let r2up = {
        cventry(
            tl: [ *R2UP* #iconlink("https://cup.kottesh.xyz", label: none, icon: arrow-up-right, size: 0.9em)~ | _Vue JS, Tailwind CSS, AWS SDK_ ],
            tr: iconlink(
                "https://github.com/kottesh/r2up",
                label: "kottesh/r2up",
                icon: github,
            ),
        )[
            - An util to interact with the Cloudflare R2 Object Storage.
            - Implemented functions for uploading files, generating links, and deleting objects.
            - Stores the credentials in the local storage for persistence.
        ]
    }

    let payit = {
        cventry(
            tl: [ *PAYIT* | _Java, Java Swing, OracleDB_ ],
            tr: iconlink(
                "https://github.com/kottesh/payit",
                label: "kottesh/payit",
                icon: github,
            ),
        )[
            - Developed a comprehensive payment system model simulation supporting UPI, NetBanking, and Credit/Debit transactions.
            - Utilizes Java Swing to create a seamless user interface, simulating real-world payment scenarios.
            - Transactions and user data are managed using Oracle DB.
        ]
    }

    let cosmox = {
        cventry(
            tl: [ *COSMOX* | _Javascript, Ajax, HTML, CSS_ ],
            tr: iconlink(
                "https://github.com/kottesh/cosmox",
                label: "kottesh/cosmox",
                icon: github,
            ),
        )[
            - Developed a web application that provides comprehensive information about space vehicle launches, stars, astronauts and planets.
            - Integrated NASA's Astronomy Picture of the Day (APOD) API to dynamically fetch and display daily space imagery and related data.
        ]
    }

    let typetext = {
        cventry(
            tl: [*TypeText* - _C, ncurses_],
            tr: [],
        )[
            - Developed a Terminal User Interface (TUI) based application for typing practice and lessons.
            - Provides real-time performance feedback and custom lessons.
        ]
    }

    // Skills
    let skills = {
        let languages = {
            [- *Languages:* C/C++, Python, TypeScript, JavaScript ]
        }
        let backend = {
            [- *Frameworks & APIs:* React.js, Tailwind CSS, Hono, FastAPI, Flask, REST APIs]
        }
        let ai = {
            [- *AI & Tooling:* MCP, AI Agents, OpenAI Agents SDK, LangChain, Pi, Opencode ]
        }
        let dataStores = {
            [- *Data Stores:* PostgreSQL, SQLite, MongoDB, Redis, Chroma DB ]
        }
        let infra = {
            [- *Infra & DevOps:* Linux, Docker, Docker Compose, CI/CD (GitHub Actions), Caddy, Prometheus, Grafana, AWS (S3, SES), Git, Vim]
        }

        languages
        backend
        ai
        dataStores
        infra
    }

    // Achievements
    let achievements = [
        - Won 1st place with a cash prize of *12K INR* in the *_Triathlon_* event at *AXIOS 2K24* hosted by PSG Tech, CBE.#iconlink("https://drive.google.com/file/d/1uGfbKHbX5grvFcklMBHncklmQ33EcxUL/view?usp=sharing", label: none, icon: arrow-up-right)
        - Secured 2nd place in the *_Code Fusion_* competition at *KRISHNECS 2K24* hosted by SKCET, CBE.#iconlink("https://drive.google.com/file/d/1uGPxS82819MtigpvXuv-XWNVGkRGHOLl/view?usp=drive_link", label: none, icon: arrow-up-right)
        - Achieved 1st place in the *_Bid Battle_*, a technical quiz based on bidding, winning a cash prize of *2K INR* at *Melinia* 2024 hosted by CIT, CBE.#iconlink("https://drive.google.com/file/d/1uIvnh5eMedk_u6gev-kx5llTTkbtp7kI/view?usp=drive_link", label: none, icon: arrow-up-right)
    ]

    // Coursework
    let relevantCourseWork = [
        - Data Structures and Algorithms
        - Object Oriented Programming
        - Operating Systems
        - DBMS
    ]

    // Resume
    [= Shree Kottes J]

    align(
        center,
    )[
        #iconlink(
            "https://kottesh.xyz",
            label: "kottesh.xyz",
        ) $dot.c$ #iconlink(
            "tel:919442928955",
            label: "+91-94429 28955",
            icon: phone,
        ) $dot.c$ #iconlink(
            "mailto:shreekottes@gmail.com",
            label: "shreekottes@gmail.com",
            icon: mail,
        ) $dot.c$ #iconlink(
            "https://github.com/kottesh",
            label: "kottesh",
            icon: github,
        ) $dot.c$ #iconlink(
            "https://linkedin.com/in/kottesh/",
            label: "kottesh",
            icon: linkedin,
        ) $dot.c$ #iconlink(
            "https://leetcode.com/criptr",
            label: "leetcode",
        )
    ]

    [== Experience]
    experience

    [== Contributions ]
    contributions

    [== Projects]
    rez-mcp
    bitdb
    chips

    [== Technical Skills]
    skills

    [== Education]
    edu
}

#show: chicv
#resume
