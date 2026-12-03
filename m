Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D592606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pHjI9RSu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd8GD9RG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8168617BB;
	Thu,  3 Dec 2026 13:20:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E4RY71sUGaKt; Thu,  3 Dec 2026 13:20:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 081B361AFF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796304009;
	b=FnIPSYCQLXfXAxExQ2CLp1R7WvSWZ5BVtl4wYTnyWN9KPuFnoWGBc3MWUuqtgU7almCl
	 40/EJANgOHQ1TD6pnn+uV3Ju8Ctn4ieFV4c2RekW+Ap/jqdLmTdT1wl9dCttZK72/KD76
	 6KG7OJfsqRtW1YY8E7tjopzR8Z7Z7QeD3dFuSdNiJDhExcMhd8fsuSqg1lmMGYmnDH6Zb
	 uvQfPE6SuT4mMxWJ6JHXqWWJFkiYUz+F38nrm699EJwjn8eoYXFmYFksibMLUXLE9+mMf
	 csnUvYUbwSTFqV+5bigVNBei7tXiFaBmjnfFxU9LJ5XhcsAQwyQTuE+LU/cxwYFuxCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796304009;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XKrpdvh7g9yIX3ojcXammWXImtHFRY6Qfn1xikN7lXI=;
	b=LnWH1FBvp9tY5L4XtNrfbl9JZ5Tx7nqr7z+BgW2Sq0MEGyGOQxHaHRgFeFHyIGWNQHJl
	 6htjKP2JkPoaCt2vkIM2T2eHfN5yvPSPfBDUiK+1WyZGlCpVUQsFf5mzqic6XDEkIf9Kp
	 C7Qawr9yRiEyZB1x8sbybThATUfNj4gbNiCL4CHoU0vUlOgAO/u8FjBNAoUOiWj8wGXOg
	 EmwnV+2ZTEIxlJVl1z/h9CPWleY/aPABM0dmhvyS+KhKT8YdRZsHM8KeZknOnN2CfhLFk
	 8BVjVI8xypg3/pMivyXigurEj5GF1Z3N4fMCG5dx3ZyOU63U7rGFKPXyKDQr1tiBPuA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796304009;
	bh=XKrpdvh7g9yIX3ojcXammWXImtHFRY6Qfn1xikN7lXI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pHjI9RSuqytyCwRMkzZgPaUj+cYQjo8MW5OxxlB1iWSWO4wOEq76VYLcGNSMKT2YV
	 sNQdKRRKJX0iTNtCDN1lL6W3HsgB+WP1Rbatqe1L9hZFI9bv7VjsdTaIe8TW9+Ktot
	 XtFWz0Wx/14MBWxZ4hrllsj3KSCDBjVtsiADJab4X71ywu39CoagOSH19abSavQhgB
	 WJiuf0dVlZ0JLN+GPXoQ7x6EZZ2arwjUD31NsWIIDBwDJM+s+E1tj5F2hY6cl6XXo/
	 Uo0yceCnNlfvGnln7kMxscvJ90b4seB2AtcOibjxHjIA+5kZ+Mc5EjkmEQTH4g+Wni
	 ob2KLtR50zuqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 081B361AFF;
	Thu,  3 Dec 2026 13:20:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D907C96F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CAC14409E0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_LyVTudAqK3 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 11:42:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 19957409D9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xd8GD9RG
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com
 [IPv6:2607:f8b0:4864:20::1236])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 19957409D9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:08 +0000 (UTC)
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1b5cd9b3131so130290c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 03:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796298128; x=1796902928;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XKrpdvh7g9yIX3ojcXammWXImtHFRY6Qfn1xikN7lXI=;
 b=xd8GD9RGO2JUufp9tt6sfVWmu5+3QFrRCg+ox1MGJhEQAdQmp6/ewNuZRXmi5JaCut
 +0TURX6l+RqKSMHlRsEdjJlOhn0j37/JPWOav2fnZqSY6E28iQHiilyz6ED5RS/RPzKN
 SFLurYAWnufy/9eezZpwTEKW20kx5ia4BL2KEz1dfmBc1PP7T06bl8xylVpeEHmZxz+A
 07Vm0d8i2UGx+du80unwJ7D0L8NEchjuqMuYGg1Lwh57Iy8XNb2gVSBZR/Ad2gHFGewk
 D2s3cXRL/xMm35N0nNkAbsw4UxyZ5KhTJT8iUVFN925hUr5jeGCmztf+H5PsUlC/kWL2
 NzxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298128; x=1796902928;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XKrpdvh7g9yIX3ojcXammWXImtHFRY6Qfn1xikN7lXI=;
 b=UyHFrpomXQCo1agM9FXWejT7NDxfPHA96KeGl/Rb7Yp/T5tqLgilVT6VLhkjEdXsIg
 bkAYvu5bUwtjAPMxmovueRQvBG/Z0z64JXFxWvp0OIfkIUe7E5igtCI3JX/pqbzIAGG+
 bbdUyFm1IwmmOaOITXR8z4TNquFpSgJY/wo3yOELPtKt1VNY3I2WT05dO8UqUQc4tUJP
 Ez+IkJH5raHLFJOttXgp0RyngTDl4l23prmvN8FZmgUde+OuOhEYDg3g5t88tSGWjbL9
 Ih2A8LAbFGv1jA8Faj2KNeZ1VZORUunbBkjGrDTsIjzWJ6HMqqxE/j1O1WktjV+JWO2J
 2dBg==
X-Forwarded-Encrypted: i=1;
 AL+hErEndi80wm3HiPLsdy+X2TR5SP33D/54Js1A9jfw0TunOnfZ6FaDSLsPKOlW0MIVdqUyq34fOTE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/qOUuz/PstEnnCNAI6atMgXqmMtG0uOvWz56QO5gXg6+WFHBYd
 IKagIbQtkYy4gN4J0MYEAFQ9s/Xrg6oAXHuIeG7SeotlhbqCH729qVzc
X-Gm-Gg: AZFdTZd0gpV7+/02QqwKW2IjV+3+3eybhJuTh1tDNwo5TroIKEeZjmEoyPkNMgo5qGt
 P9R5aifznx6eQU0jn/6bTisJ5IgHAQCzVUcy1xQa1IE5fLYZb3Me0VPKHO4ORcowwdPkWixQYW8
 BrgzrxVzLAn2pyv6CguqmmKdRURAbhN7JF0VoGW7NL5mn8K6gH7y6GRztthUcFM/nvh3OYe2kI6
 MJZYJfzjStG3En0vYmKpd9A92whNe6mGL4l6rcn+2zwV1eXsS66OCP0qDiMZ6ZjhTpXC+8wkEpx
 XMLPulu0iWkT1C41Tk+pepcOA7wIxnkKLQ5uDqps61wo9y+Ry2yYg5KFkMgxI+uj6kGwQoa2C/M
 1Sp8uPPbNiGbSCHJ9biifOKDW135Gi/IAh/lsbPtIZW1gKeGf9VCL6Be4M6VNmxSLP1JxSsD8Dr
 4BbLo8Nr7WaEgiG91cSLqbekGZIVwWDgqBS8FeTClsUnPSzZYwWi0NWeJT8Roq2v2DKra1+2Tzn
 SxKcS4qMwIvXiq/aarl+suPnjeo3zBdX4EL3TESZOMyUknk9Q3KFc/qAbOUJvtNf2WqV7NYgjMg
 XpWZelKG4El68WNlyZzXMubt5rpDNNlekGy7mf+mgPOTsNdisxDpZd5av39qwBcH6Lej4J6z/H7
 P
X-Received: by 2002:a05:7022:3706:b0:14e:61bb:ec3d with SMTP id
 a92af1059eb24-1b5cecc944dmr1508235c88.16.1796298127825; 
 Thu, 03 Dec 2026 03:42:07 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm105092306c88.10.2026.12.03.03.42.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:42:07 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH] rockchip: bootrom: don't return to a boot ROM that loaded SPL
 over USB
Date: Thu,  3 Dec 2026 11:41:39 +0000
Message-ID: <20261203114139.678360-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:20:05 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPL returns to the boot ROM for its download mode when it finds
BOOT_BROM_DOWNLOAD in the boot mode register, set by boot_mode.c when
the download key is held or by a vendor loader (Rockchip's rbrom).
When the boot ROM loaded SPL over USB it is in download mode already,
and on the RV1103 the return hangs: the board needs a power cycle.

That's what happens when the flag put the board into MaskROM in the
first place: the RV1103's boot ROM enters download mode on the flag by
itself and leaves it set, and the SPL a host then sends over USB finds
it and returns.

Clear the flag as before, but return to the boot ROM only if it didn't
load SPL over USB, going by the boot source ID it leaves in SRAM, as
spl-boot-order.c does for the same case. read_brom_bootsource_id() is
part of the common SPL board code, so check only there; TPL and other
SPL builds behave as before.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Seen on an RV1103 board (Luckfox Pico Plus) with Simon Glass's RV1106/
RV1103 series applied, which isn't in mainline yet. Build-tested on next
for the boards that build bootrom.o: rock, neu2-io-rv1126,
sonoff-ihost-rv1126, mk808, evb-rv1108, elgin-rv1108.

 arch/arm/mach-rockchip/bootrom.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/bootrom.c b/arch/arm/mach-rockchip/bootrom.c
index 1db38546d..c7dd58e6f 100644
--- a/arch/arm/mach-rockchip/bootrom.c
+++ b/arch/arm/mach-rockchip/bootrom.c
@@ -5,6 +5,7 @@
 
 #include <hang.h>
 #include <setjmp.h>
+#include <spl.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/boot_mode.h>
 #include <asm/cache.h>
@@ -30,6 +31,19 @@ void back_to_bootrom(enum rockchip_bootrom_cmd brom_cmd)
 	_back_to_bootrom(brom_cmd);
 }
 
+/*
+ * A boot ROM that loaded SPL over USB is in download mode already, and
+ * a return to it for download mode hangs, at least on the RV1103: the
+ * board needs a power cycle. The boot source ID is only read where SPL
+ * reads it anyway (spl.c, the common board code).
+ */
+static bool brom_loaded_spl_over_usb(void)
+{
+	return xpl_phase() == PHASE_SPL &&
+	       IS_ENABLED(CONFIG_SPL_ROCKCHIP_COMMON_BOARD) &&
+	       read_brom_bootsource_id() == BROM_BOOTSOURCE_USB;
+}
+
 /*
  * we back to bootrom download mode if get a
  * BOOT_BROM_DOWNLOAD flag in boot mode register
@@ -51,7 +65,7 @@ static bool check_back_to_brom_dnl_flag(void)
 		boot_mode = readl(CONFIG_ROCKCHIP_BOOT_MODE_REG);
 		if (boot_mode == BOOT_BROM_DOWNLOAD) {
 			writel(0, CONFIG_ROCKCHIP_BOOT_MODE_REG);
-			return true;
+			return !brom_loaded_spl_over_usb();
 		}
 	}
 
-- 
2.56.1

