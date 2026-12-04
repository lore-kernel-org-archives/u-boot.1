Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608B2606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hw/v6M5j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZzmOvZf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B2D383AC1;
	Fri,  4 Dec 2026 18:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2FYze093fofZ; Fri,  4 Dec 2026 18:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8096983C37
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408131;
	b=s2UstOPWpQsx3Gu1aSZTt9LNklAZlyPO+bQ8vTVJINcI6Ejd1z70wn1V+Drm7xfPitYr
	 U2QjPgSN/2lHkF74iFNnp2m/23s/lRyeJPofcdvtUDUb/CZpo5pPT2laR+aipoWsmJMfh
	 slFX88FeSsWqd6ezkpy/orAES5nL94ZvGXzWvbuA4q9RYsiGX2zL2LkC+GyBOl1MaiVvv
	 pkZQkBJTIocsVE14FKG1gb4uOCQUJ6Fgbojk6dAoCfBoHVQuT67iSLybGkh/OwLozohAT
	 mVQ5PhRRfXwmt8dOIWNucSFUSz4CMsMx5MghTKGByARklXSpXU0lxCIynNMO4ppBZew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fn+CA6nxp68ev3E+fJ0OYLZ+/NHM7BBLiXlOD2/FuQM=;
	b=Jpr0tmsvujQOppIc/FMPRnZ6JaQ2gWI2ZhGKWFpEn9mkoeMFH/4TAy0VaMPsueIawapz
	 wiiCsRJGZm+i/yXZbNa6JAahkIPiHJ7gqUVt0apYEtXLtBU/w1ZiYPtcQKhrAvy59wGrU
	 1ji/RzpYWeIZWm4T1nIqGyNm0SYyVi+Uelz2IoPOdU08+W5V4fGFXIsmRthGnhQ+tVoqh
	 IZ/Y/9oKgNpodmD77xYb77RZ1JEjhZ6rgPuWOEcEf6Nx+TlJakzuxOxgQLky+7vnLiw74
	 7bDxoJZLO5nP2AlbXxDCXVlq3V7oQZPwCd4/MBQK7TcJnDy6I7GR1sHwHvyTEtY6RYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408131;
	bh=fn+CA6nxp68ev3E+fJ0OYLZ+/NHM7BBLiXlOD2/FuQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hw/v6M5jtwimFU6/hPOtZyNY14StbN8mHsatHvHWtys5emyKuGDG8tOtKgYJaEqk2
	 mZUX3glwyAmQwL2UYrdOCsVQzAjN87+oGwMZnS92XQ7qkrXQLjHmrU4Mza8KDHCuVs
	 QhrDMnvtTJq33Djp1axAymjEpBp+F6c9TnfQy4susPqz/lORqEDoEv1TxrMLY952oI
	 p2LK8QoZPOVsRApw3rd7wlmPUJMhpK6HTgTjXPXK75tpb1eb3jFBTyWHQ3YSb/Wa7i
	 VXdEDFL7QGjg21znj6DbwXXdgyGUnLCVlxQhXYPFXrMEqXSy11ETxOQGVeYpaUrXrL
	 QF1etAau/niqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8096983C37;
	Fri,  4 Dec 2026 18:15:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5EBCBF4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D3D5A61BF1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ib9_G8vSqgCW for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAB4561BE2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sZzmOvZf
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DAB4561BE2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:45 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a358881793so636833f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404304; x=1797009104;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fn+CA6nxp68ev3E+fJ0OYLZ+/NHM7BBLiXlOD2/FuQM=;
 b=sZzmOvZflzysqxTEibjASSD375+Hw3QmAGTAjtts2AvXVu6ZhhaI8zxX8NPuoikUKd
 eBgOLrSsYsUGJ9sI21Ug9HvkJFB7j53RxG8sjHQc5qFAPJy+7e8kB/K4RCL0YBER7m+b
 3WCL+IkYQtNPJC0E56zuVWnQp5SudOskvP1mWdORqwcfDFIz2AovZXQ6bSXQ/naV01kJ
 lTEwGcK9vyYDhLDVgPJEzBOZAABZrJ7GnpZRQqNrtthi2mLv5e/9phBvGim1m9XOpt3j
 0mZ9uRHTyswWIVPirAqRA9ktElZL5dJg9/nJP3gyNBhkibmQCIcDze/lw/ZV0IgV2Pja
 InCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404304; x=1797009104;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fn+CA6nxp68ev3E+fJ0OYLZ+/NHM7BBLiXlOD2/FuQM=;
 b=hDRcX5hdf48V/cZKkZLvSdwkkLNSRzzzMjquE3PDUgBPytt9WSiKV/f1MrskOrWJpY
 OVmnxyviLuT3QpFIQP8yYlgYxTJs5w+WUz0DbaXC2Eegla2dmpUyb/slyIG0ENkqIsN+
 eM4/eM9X6/qCjzGZGpnJn1VeIbBBXHbxsE1Gh9wmiaKBUAvJZuXWLgizWtYOCumexFhz
 4LL4lL5Wk96omkO5bnycWuBNdvA6y+v1Qj+At5WEnlQQKTpudF+Y390Va7xTeApiZw7H
 /PmcqU0OQAoo95ZlxAFl5dAeemDTSiQsVllY4g4o73bSsnkiaftPhy4nPXl25aVQUnuU
 9p0A==
X-Forwarded-Encrypted: i=1;
 AL+hErFJvOqdJD/YIHAKo0x8ub+ka0L0CalXLVyW/LCIRFHWg29O3EBBgAW1NLwfxeRDVWNO+wBvARs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEp/ya7F0LMRkcNOuTqG6X5+kKs7CV+yg6gJjkJwe2M+77lYf2T
 0q0GQK8I6Un6oFOLOoLjdOgo7ZwFP/HUptBUh4qS2+SikdPgRvHCYNPagAexjWEZn7nFJw==
X-Gm-Gg: AZFdTZdnWSJOBUsHqZ6gh8SSg47u4vJ2kwVVuEqMgiaRqwfeRcZ+RQUilLCBs9DXBIr
 0mHYfCK/uoU7O1RpZ5k4SUuteqlnGZOOBlrtygcGV1E3Tl/fWpDOk5RfWJKANqt3opr6gFypmqB
 KbbWBHzbAxa2/HZtwSQGFsaUkHpMHD6MvwtTe+SYrmFqVL2cl3TbtyQoq6UVmaygyZtxwpyRsyO
 fPPUWnj3ZHBNmuUzZEu5+7SJ+1znv/cqNQWocJiVWPC9w/yGTyZeS34VX1FqZmvGWKt1cFUBD4N
 1ZNJfyF504XJUAdSCzMfF5GqElcvShxGGMAVMCjlE58WA1Oqc5xnafRniJVgbTegVYK5SaPYB69
 pKQMv16SnWMSSNwZvhKAwsxQsDingDQ/1xhUPw+FqzvM0rwa7ax8ZiGw3RbQbDBMERDTguzCFvT
 h9IfAcsFxENDbcVz1l4t8JFIewRgurnjmckLO9tTtJoomdOk4hKGkpm/uj6Hexy3XxKHB7lah58
 oLG1kzFwt6pBpVbWW80zBU9iRUTKGlO7dIt19GN/BJNvJlbq0wlVaqlBwUaYMQg7bbeiN8ETuLI
 eN73DRVVAHV6BT8E6XOCWEYYObSUFrrH7EZNqYC4HRE92fxWsyerkjWTQ+FF761/ekrt69MuCxK
 Q4N0Jv73/71LbQFxzx4O/PxwceuSwxGigEQ==
X-Received: by 2002:a05:6000:18a6:b0:4a4:ee9f:a3d9 with SMTP id
 ffacd0b85a97d-4d1e8dbce4dmr5700167f8f.16.1796404303553; 
 Fri, 04 Dec 2026 09:11:43 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm6496568f8f.36.2026.12.04.09.11.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:11:43 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:11:36 +0000
Subject: [PATCH 2/2] watchdog: sunxi: Write the sun4i enable twice
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-wdt-v1-2-3b3b70b640da@gmail.com>
References: <20261204-sunxi-wdt-v1-0-3b3b70b640da@gmail.com>
In-Reply-To: <20261204-sunxi-wdt-v1-0-3b3b70b640da@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>, 
 Samuel Holland <samuel@sholland.org>, u-boot@lists.u-boot-project.org
Cc: Stefan Roese <stefan.roese@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404296; l=2601;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=qRY7NMSqOedbsvPT/+hvD7hcOVWQ03m0414mD3FCEOg=;
 b=HZQDfFDCHdGXZJAm27CWc9AzXhLpBPNszvVi5BeYdugSRXdEeWWPsaaJ+GQO3KDTgSR2Lrt+h
 XUWwqcB3P2XAGskqXBLSzJ4RrsCASN8yemFzqI740CG64WKywD3xKHW
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the sun4i watchdog block, as found in the A13 and R8 (sun5i), an
enable bit written to the mode register right after the other watchdog
writes is lost: it reads back as set, but the watchdog never fires.
sunxi_wdt_start() writes that register twice in a row (the config and
mode registers are the same one on this block) and then reloads the
counter, so 'wdt start' leaves the watchdog disarmed.

Write the mode register, enable included, once more 20 ms later on this
block. At the U-Boot prompt on an R8, right after a reset, writing the
enable again 10 ms after the sequence armed the watchdog every time,
1 ms later only sometimes, and a pause before the first enable not at
all.

Fixes: 93d34faeda4c ("watchdog: Add a driver for the sunxi watchdog")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

measured on a NextThing Co. CHIP (R8), every run right after a reset.
At the U-Boot prompt, with mw.l:

  sunxi_wdt_start()'s writes, back to back           0 of 3 resets
  interval, 1 ms or 100 ms pause, then the enable    0 of 3 each
  back to back, then the enable again after 1 ms     2 of 3
  back to back, then the enable again after 10 ms    3 of 3
  back to back, then the enable again after 100 ms   3 of 3

Then the driver itself, chain-loaded from RAM with CONFIG_CMD_WDT and
without CONFIG_WATCHDOG, so that nothing serviced the watchdog
("Started watchdog@1c20c90 without servicing"): 'wdt start 16000'
reset the board after 16.0 s in 3 of 3 runs with this patch, and in
none of 3 runs without it.

Only the sun5i part is tested; the A10 and A20 use the same block, and
the extra write is harmless where the first one sticks. I don't know
why 1 ms is not always enough.
---
 drivers/watchdog/sunxi_wdt.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/watchdog/sunxi_wdt.c b/drivers/watchdog/sunxi_wdt.c
index b6cefe09029..1130fc79298 100644
--- a/drivers/watchdog/sunxi_wdt.c
+++ b/drivers/watchdog/sunxi_wdt.c
@@ -91,6 +91,17 @@ static int sunxi_wdt_start(struct udevice *dev, u64 timeout, ulong flags)
 	val |= regs->wdt_key_val;
 	writel(val, base + regs->wdt_mode);
 
+	/*
+	 * On the sun4i watchdog (measured on an R8, sun5i) an enable written
+	 * right after the other mode register writes is lost: it reads back
+	 * as set, but the watchdog never fires. Writing it again 10 ms or
+	 * more later sticks.
+	 */
+	if (regs->wdt_cfg == regs->wdt_mode) {
+		mdelay(20);
+		writel(val, base + regs->wdt_mode);
+	}
+
 	return sunxi_wdt_reset(dev);
 }
 

-- 
2.56.1

