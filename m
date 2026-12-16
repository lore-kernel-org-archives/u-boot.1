Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36594606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VvVMOK96;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoUyvuMJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 967AC820AB;
	Wed, 16 Dec 2026 08:35:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qVDsyxi7EgYu; Wed, 16 Dec 2026 08:35:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95720820AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410129;
	b=jaZFyz3hdyT1/GDovDMlXxP6GeodtJCM1w8/qDqFL/O3WIymujILmvzmACHyTgM0o//2
	 dnDkNS/q0oW6rLQMsssH5Zbm+fs4wzS37tFOONszeI1kCpN7+kX2Psxe+LfpvN52eGxv6
	 t/zRuKFmI6ktA06DnyjrS2Vkv134A1DkoBtHpqHrtL8JvNack5fXcFZuOktvnhjR3R2BE
	 NE7meszFopa9AGU8hnA0WItGFkFfmXSSdap6QJ7htjuzk1kCLxZJZXzixQ4sjHp3tkQ/t
	 SxU6KwQ+G4BvusA/53a2x5s1XMu0gb0CWs4Wpsm4qpCRVLZa/43awmKka7W23jzpOTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=U+XyFTdlD31UVzA5BKcRAPLv6UsP0mplUQKt2MR36DU=;
	b=mSlyRwWAPzSxdGmitS6MZvjwXO+CP03s45fjoN5qu44Y2FT/5KpzDgE9nYofyGHWDxEL
	 5srLxdtr2qLkXYjSSG1Q99DD62sbJMZwCBtjbYkxfeTjyi+WRVp629YRzvcXlE+TvYA6D
	 lJ9j5ssZLIDdKl7y7jjmx3KS+ixObiiYLvXJrK6bTB/L0HIIzrxnaif5R4xptXxslNgZs
	 YrYKD01ZgymfMLveecDLLACstF+Z10rjtBirp6VLlzPM6/zqO4x5Ynz03QllpODBv0qom
	 mNgqqDms6nsllKPWpiKmglSc+GcTr0uMqjecL72hnD0xKjAGhVETCiOeZWSJViq4pPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410129;
	bh=U+XyFTdlD31UVzA5BKcRAPLv6UsP0mplUQKt2MR36DU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VvVMOK96uU0VbhUArVYibr/9HMgGxsgOyDh93Rb8h9ZoZm8fFaxNJLq9pMBy3Lpdr
	 4WP4DB5HK8B3fNLPKFNRh4RzHl8EcooskAW3CSnIkOdITDJaGlsBcy4UmypMcYx7jn
	 UfpIgrsa0B4ZYnp0vHuIXXSzMbvjALulUhK18bo0nQoheSx8IKgy4oseGhrzB/nfsm
	 Rntnte4BUVDqHjisL7u9uw4qYnNBjns6ZHItd/5sZrSJYmMkCWe7U1hsnfZqwom2Z8
	 IgF0dS5tk8ODMlWQlzcHLS6014RHawQuzmhqGOkDLqIVXdHjSlBe7pDrDUiljTR1zt
	 y/jZl6Lr1GWGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95720820AC;
	Wed, 16 Dec 2026 08:35:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B9D04AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 718B240EEC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNC75l3zYDmN for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7904A40E7E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eoUyvuMJ
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7904A40E7E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:25 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so1261856f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410123; x=1798014923;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U+XyFTdlD31UVzA5BKcRAPLv6UsP0mplUQKt2MR36DU=;
 b=eoUyvuMJiVMzzqzSCx0F4U40JsT7pqIYrH5yIeS8ij+7A38SOJpWx1SMmBhEa5T48Y
 +lg0+13NIxtlJ8XMZNxoHwCZwb7gyW93akgLrHHzpympuvRKlFU4Ye+0p+M8dASKQEzc
 4crogU00pDB5aWyURPv0kGSlcCRxSR3U/QbaOjXBpaThLpgAUzxI56br6u0YgeK9ABRU
 OWgg2/a06tTzBx0GzE/oYEofKY9Qc26NJt7Ii7TujY3zzEQvqcGNm4p3IKah8armysBm
 kziReVv/t1dl1H72yu4AlVVJZ9h3C8FBcwyVUfhRGJXpqEXAcck7tEKlj4F5isODtmv1
 jFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410123; x=1798014923;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U+XyFTdlD31UVzA5BKcRAPLv6UsP0mplUQKt2MR36DU=;
 b=AZ7RRcNHZ2rau2cf9tprXGHnvghT9Y1rv07cO31UFiNtZT2vEzY/Uan+h+wowtGrSf
 Hlrs3zr4W7RuNpyUn8a8tf74DCc/voIKjQTWt9xdR3MCridbhvIb2qRx4DiedBHBWI/A
 4kvkk4Bo7R3hDBsjhvioETnyL/NjgL7WhMqeuKLBoBEOEdp6Jp/5NAPd0Y5VUwhYs08N
 VQnqfA4yCxK8znsfXkIhaYNDvP4sIsonlpVfJJiHzF2A4VPTWNyrDHYZYt22Oj73RRkW
 Lpw/+YHb87snwWQnG3dhuGTZNIVmtumAWav0kss8wzL2K2knCh6Fi3GQctLzrMmn3TmL
 y7pw==
X-Gm-Message-State: AB4q+uFFevfr8jt66wLt4ZVhDxgPSTqutvcuhkPb/nnKmPkDXoEGaVBz
 EEqYotp9xd8jchEebCkIe3u28nwYYzLndgvikTLIdfliEBixjlHOj/vyqmkyI4ihr4k=
X-Gm-Gg: AZFdTZeASNFkLyviVqDu9Ahs/2LHVlCDH7vVyDTJ0tOVqvwkNKSuVTGTM2UnRbGRrG6
 uFshD8Yr1hL3MZbPdH2Skrp/H+QYi/YAJ5M737z3DH6TSSJvdh2H+smIise3XJyqveVOieEB+p7
 cPZKUJYwD8bgAbZ05OYBDbcEDqrGggEBIkR/Db4TRhwURpEofFZ8s8ngWmdFjs9zFYsnQzmb828
 oPRFm8Hs9hR5kBKUbHI12zyLScXRIZJCqLTFKC88DUeMaq3aMlO2jtLZlJUrwcBubcUaLaKhMse
 bEBaAoqlIN57eIY2WmqKJYuBJZ1rSJeb0cW+Ky5C+mgz/Jt8uzlwl/FoRor+6PFBTZujITb/+OP
 o5FVzgkV3arorq7SFDbD4S8Qy8yNE/NeVDFJX80pOyNUaBamVvVWjgMddwWjKFtn7R6/gL4RUTS
 gGznqmgqD5W7+KpJ6rr8qSCUoSAAMeAWG47un7e4Suz7VnaSqYHr7lVGInBSgL+34KpjW/WLcDq
 xbn7dk0jVNJW4XgDM7TcKVPx0jUhkd3MraBsbibZgIkOoA7piW7kkOrXWZvGx7Qat0DruaMvkx7
 +Z061FTqJjLVok6FPInrOGH/wmxG7DgAtCSktI3xkER/LkVlyo/09D4aiox1ib48vbMdp3c51tS
 bkHoB1fpAoIAXKHaEYrb46Wbqu84AdKdP+6X4E4jDLLcKu26GzQrdIcxG9B0Ud6IXns/cqHQ=
X-Received: by 2002:adf:e009:0:20b0:4d1:8b3d:7b69 with SMTP id
 ffacd0b85a97d-4ea7f388c62mr1940497f8f.41.1797410123439; 
 Wed, 16 Dec 2026 00:35:23 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:23 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
Subject: [PATCH v4 05/13] powerpc: mpc85xx: Discard LTO keep-syms sections
Date: Wed, 16 Dec 2026 10:35:00 +0200
Message-ID: <20261216083508.51959-6-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With LTO, keep-syms-lto.o puts pointers to linker list entries in
.discard.addressable to prevent the entries from being removed. On
mpc85xx, -mrelocatable creates .fixup entries for these pointers, and
the linker scripts keep all .fixup input sections, leaving
.discard.addressable in the image.

Discard .discard* sections and the .fixup entries of keep-syms-lto.o,
which point into them. Otherwise, ld leaves zero words in the fixup
table, which start.S treats as addresses to relocate. With them, the
Turris NOR build with LTO hung after the DRAM message.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: Marek Behún <kabel@kernel.org>
---
(no changes since v2)

Changes in v2:
- shorter commit message
---
 arch/powerpc/cpu/mpc85xx/u-boot-spl.lds | 11 ++++++++++-
 arch/powerpc/cpu/mpc85xx/u-boot.lds     | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/cpu/mpc85xx/u-boot-spl.lds b/arch/powerpc/cpu/mpc85xx/u-boot-spl.lds
index d918b4395bf..dd4d18bc24b 100644
--- a/arch/powerpc/cpu/mpc85xx/u-boot-spl.lds
+++ b/arch/powerpc/cpu/mpc85xx/u-boot-spl.lds
@@ -35,7 +35,7 @@ SECTIONS
 		KEEP(*(.got2))
 		KEEP(*(.got))
 		_FIXUP_TABLE_ = .;
-		KEEP(*(.fixup))
+		KEEP(*(EXCLUDE_FILE(*keep-syms-lto.o) .fixup))
 	}
 	__got2_entries = ((_GLOBAL_OFFSET_TABLE_ - _GOT2_TABLE_) >> 2) - 1;
 	__fixup_entries = (. - _FIXUP_TABLE_) >> 2;
@@ -63,6 +63,15 @@ SECTIONS
 	__init_end = .;
 	_end = .;
 
+	/*
+	 * .discard.addressable of keep-syms-lto.o only keeps the linker lists
+	 * alive during an LTO link. Drop it, and its fixups with it.
+	 */
+	/DISCARD/ : {
+		*(.discard*)
+		*keep-syms-lto.o(.fixup)
+	}
+
 #if CONFIG_IS_ENABLED(SYS_MPC85XX_NO_RESETVEC)
 #if defined(CONFIG_SDCARD) && !defined(CFG_SYS_MMC_U_BOOT_OFFS)
 	mmc_u_boot_offs = .;
diff --git a/arch/powerpc/cpu/mpc85xx/u-boot.lds b/arch/powerpc/cpu/mpc85xx/u-boot.lds
index bedd2d47472..4bb9b4ecfb2 100644
--- a/arch/powerpc/cpu/mpc85xx/u-boot.lds
+++ b/arch/powerpc/cpu/mpc85xx/u-boot.lds
@@ -49,7 +49,7 @@ SECTIONS
     KEEP(*(.got2))
     KEEP(*(.got))
     _FIXUP_TABLE_ = .;
-    KEEP(*(.fixup))
+    KEEP(*(EXCLUDE_FILE(*keep-syms-lto.o) .fixup))
   }
   __got2_entries = ((_GLOBAL_OFFSET_TABLE_ - _GOT2_TABLE_) >> 2) - 1;
   __fixup_entries = (. - _FIXUP_TABLE_) >> 2;
@@ -107,6 +107,15 @@ SECTIONS
 #endif
 #endif
 
+  /*
+   * .discard.addressable of keep-syms-lto.o only keeps the linker lists
+   * alive during an LTO link. Drop it, and its fixups with it.
+   */
+  /DISCARD/ : {
+    *(.discard*)
+    *keep-syms-lto.o(.fixup)
+  }
+
   __bss_start = .;
   .bss (NOLOAD)       :
   {
-- 
2.54.0 (Apple Git-157)

