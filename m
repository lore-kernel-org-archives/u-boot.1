Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A94606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FfxBc8fh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGlnkJYB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7BFC582094;
	Wed, 16 Dec 2026 08:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mFVXXmVuoQsJ; Wed, 16 Dec 2026 08:35:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9FA158209D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410132;
	b=tP9Onjnk+CsF5+IBm9sG3SjZLjr2+e1W1al3c7634J9IlGu2fceKdCPF9yoFq0jxsdIX
	 5V26mrupJt0jk1i+xsA2ttKHPFtL8eoxi4huW7gE07JptCIHB0f5qN+MzlPiaWmHfTKU1
	 GHHBygqGTj3HDRDgUsk86B2gBLd/lnU8qTq6ObwTHLpRsPSxDgZ6xZw5Ri7GmloeIxYDc
	 oR205n5Bsm5I8/tQZsNVWqDtKB2BFPb27T4AgprIutcPpZM5PqLLSGaHvFa0tLZPqNA0e
	 crx7DYLYemDdHxLcp1TtEF4iientGppcoKhRSuO041YC1H7y1FuiHmYKCY7QnFl2vGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410132;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X4ZOmdGLXXLGf/QuQLM32JkNjuVCJ5tEyC+9djhAoJQ=;
	b=PLzjNH0X+Fr22oY8aVrScdGJ2/jDGianwH4i0g8Yo7+GvHYi2ndlSQKsDIam+0V8natr
	 r1WxTcvXyfLR9ZAVQFhNMyaYBwtiRTHrI3OBlohUuo9TQzQfWHUABjou7BbxoPgGWvtJc
	 clJrvr+rDme8lDdNvEqFjYlAAcLzpS96kQIIVjFMEe7CDQByoyA3RabCwp+VU7Ypk2wUK
	 Hhqba7DhniOfHYYqHX16i/j/pjUMtVuNjbvJKDyQjZ2dsICdfOYJyZlwvHXlqZUugP/2Q
	 JDl6n+MECeVCxHjt2GvnWNHrTKkiQinR15vrcMnH678bVvX37A2OSWmCDDpEDhV3UeQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410132;
	bh=X4ZOmdGLXXLGf/QuQLM32JkNjuVCJ5tEyC+9djhAoJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FfxBc8fhuXaU4DVKlMu9kTpT8nu0Vq1cVZkfQQ3igdMNBmp8KFEiLToUynnWAp/7C
	 f4QJqL79QRM14SgJEZLVYhm6NgDzwOmKZyYHQoaCHfNRQf1MUM5yk1cy7ebpHhUepS
	 vQAqp2fgajMvNdVH99aa9Y5fOlvTrfb0Skg2ia512IbBvHQqCtG9GsWt5zTVy3w7pw
	 TUR7IAtps89raTtj+r9x/M6wk2nOQIquPjSnLu3XIt0BsdI3ZyWeR6eSo7dlEsdZbk
	 zDxr5a52XS4hMqL5EoAAqF54TP6uTUZB+Awx1vHHuBjEF/AWI1SjQeTjtYrsrH/9OJ
	 aAsMSGmyVEkHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9FA158209D;
	Wed, 16 Dec 2026 08:35:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 93F61105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 48C5440F1D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F78vFGkRQCLC for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD61340F0B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZGlnkJYB
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CD61340F0B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:28 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1251699f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410127; x=1798014927;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=X4ZOmdGLXXLGf/QuQLM32JkNjuVCJ5tEyC+9djhAoJQ=;
 b=ZGlnkJYBZF17QbG43FvMlHHYdlAnILy+aJirYinggA+he0bq3dTqPmR60fI/LUyoHi
 993JK3XgJh7UC52h9N+1jnmAEilb4rM8BnNk1+wRtpsRL4hWZLZA0E0HbLT2ZbIMqBB+
 C2UvQE74nQBkX/+xjLW1awfKDz/oLhgDiVXGSz1skzPCDZmPFaFvjo9HGBqtFEuqbKr8
 0FSAPU4pPKff5/o8NoYcWT5P1+NemHXfG2GLmkpGYRhCvnWAx+IYEeCvQkwGEalbRXQ+
 zV7kQUkLSb5CiX0BQ8xUbzuiE0ZHJ9c7aXPRFc3cDVYhMnTSV3nwPk1ofj4KKKcm36pG
 ZDOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410127; x=1798014927;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X4ZOmdGLXXLGf/QuQLM32JkNjuVCJ5tEyC+9djhAoJQ=;
 b=xtEOnoC8ko69KRChw+G0zLtb/RnCp/kAAwoXNU1z63jkxOeMHrbFm4GmLvE0EYEKMQ
 byHAxM0InbFyz4uFlprkOBfjHNFwMhxUMpdGX04dC5rNYjyahhNsiTKXAOm3/F70a3Pd
 PNpXcLf7JLw58BzLByPCFDELNTcH63ZX3DRS3wT5lyNAB5aWki/ZyGKilGdNUxMgqaE+
 DtM8tvaS0V6evZHz+uUZpSV/NELG1FdR+/pjLtw6cG7z+i3yWJY+oskMx3vIBpB2xzkF
 tWCFkQs2cQN4q6JwmYnhkg4u1B1+kWajaWeVPjRqqbpQqUn187ojJ3ZdRP9acllQvAeY
 oqCA==
X-Gm-Message-State: AB4q+uGAsGpGjxLF7Gsn0qVdFSQ1MBgDokF1jJDF54PPfF90F+f+IOfW
 f/X+EvxVURDGUorfBMftKVKYolTR+u7fjCEpqdzf/XebyHjgJSHD59DJo4TCXYQgTMU=
X-Gm-Gg: AZFdTZcEI36KOmmpndD6y0xYctHFP6pbD8iwq6XVQhIGx9UAVwZnX5nPVNUdpllbf1U
 bX6jDgP+xGAcPqNsKGzkjntD3Hpx6SifOTf8zS3uidH1OrrugbZ7Ff444TPu+2fGnC4LkmiWbd9
 DJVaaTzvMyQwjXMKeQj8AsAFp8kjJLwaOrkaEXsma5E9VLAmWXB3hRWsGLUFAFHFJOLAGS8tGC+
 XwZQIWNHpUJ0IJj0BUQflXKsbbYUzTPeWWQ5hyDoXoKFoSXU2ATtZboYUiA3yit6YKVpksR5kcp
 KL97/hRhB2Nqy6iMM0DAvKzxBpd659cLFN1gdk4nTbDMhTrexO+0JYTsiUfXNVVCn4p26VmSWUN
 R92g/y8r7kOIjGolmlcV0dBUpgaS90gYGiNxgXZnBhzwP//mJjpTCXaGdCtYXElv6UNQKuOxH4v
 pBesk1jUPkMt923uF3GZiWcRtjz5i2vo7V5/sHN1BgIvqzPnQhijbRSYxqLUiuD7g2S3TW6F74o
 Q3xYKERRB4W11/D5buYRgpMsFl67LmxIGWvPorTCZP+7GJa4dPIMBonZUw+J20f+z+i7581CSh7
 TFoldOqsYXimUbk3eeebo4RAJZj+4bOZHcWc4eK+KU72A93DWK6qfWOIIit6CvrRJf3iynjhzaj
 foRhux5ahtMUf4DRIJzLcIkEYMRMDmRpYvRd6rfugwXsXLF1hNNXoFWRB
X-Received: by 2002:a05:6000:1869:b0:4b7:6ea2:54be with SMTP id
 ffacd0b85a97d-4ea7e41e80emr2906612f8f.14.1797410126544; 
 Wed, 16 Dec 2026 00:35:26 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:26 -0800 (PST)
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
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 06/13] powerpc: Drop -ffunction-sections and
 -fdata-sections with LTO
Date: Wed, 16 Dec 2026 10:35:01 +0200
Message-ID: <20261216083508.51959-7-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When LTO is enabled, omit -ffunction-sections and -fdata-sections, as
32-bit ARM does. This affects U-Boot proper only, as
scripts/Makefile.xpl adds both flags for xPL builds anyway.

Keep --gc-sections, as ARM does. It drops the .eh_frame sections, which
the linker scripts do not place.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>
Cc: Marek Behún <kabel@kernel.org>
---
(no changes since v3)

Changes in v3:
- compare with 32-bit ARM, as ARM64 keeps both flags with LTO
- drop the sentence and the note on "Makefile: Set LTO_ENABLE before
  including config.mk", which is in next now

Changes in v2:
- new patch

With Debian's GCC 14.2, U-Boot proper of the 56 mpc85xx LTO builds
changes by -5177 to +5632 bytes of text and data. 54 of them shrink,
qemu-ppce500 and turris_1x_nor grow. SPL/TPL sizes and builds without
LTO are unchanged.

turris_1x_nor grows only because its code now ends past a 4 KiB
boundary and the page-aligned __secondary_start_page in release.S
moves up by 4 KiB. Without that padding, it would shrink by 82 bytes.
---
 arch/powerpc/config.mk | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/config.mk b/arch/powerpc/config.mk
index 32e86d84a12..557d9360e3b 100644
--- a/arch/powerpc/config.mk
+++ b/arch/powerpc/config.mk
@@ -3,10 +3,14 @@
 # (C) Copyright 2000-2010
 # Wolfgang Denk, DENX Software Engineering, wd@denx.de.
 
+# Keep --gc-sections with LTO: it drops the .eh_frame sections, which the
+# linker scripts do not place.
 LDFLAGS_FINAL += --gc-sections
 LDFLAGS_FINAL += --bss-plt
-PLATFORM_RELFLAGS += -fpic -mrelocatable -ffunction-sections \
--fdata-sections -mcall-linux
+PLATFORM_RELFLAGS += -fpic -mrelocatable -mcall-linux
+ifneq ($(LTO_ENABLE),y)
+PLATFORM_RELFLAGS += -ffunction-sections -fdata-sections
+endif
 
 PF_CPPFLAGS_POWERPC	:= $(call cc-option,-fno-ira-hoist-pressure,) $(call cc-option,-Xassembler --fatal-warnings,)
 PLATFORM_CPPFLAGS += -D__powerpc__ -ffixed-r2 -m32 $(PF_CPPFLAGS_POWERPC)
-- 
2.54.0 (Apple Git-157)

