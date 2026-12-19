Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F3B606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mCwhFzEn;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TNu8uL+f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83A71606DC;
	Sat, 19 Dec 2026 09:43:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DzsCWIWonYcS; Sat, 19 Dec 2026 09:43:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DADA66068F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673388;
	b=GFzXWqXdAwWp1qxwpc/QW4e4zJkf8FbN58P1DVgV8q7Vmx76L6FH1qdgf9zmzMtb3eiS
	 RU+8tJnYiQ+7t8S+SOc1LiXek9VMbKfFP4WfJcB/FKFcFhHdAkbV6UTHVFRRrGhCiQLw7
	 v6TbiFMNMYR6wYWYI5hLBnqVSviWIOIeyHxl+7HW96mdtqva34MLk01yQFXMkk9iRo/3r
	 wGGIQIhvQefD3kTHekD7VxGD8Wt7FhI3X4O7YwjBNPIOC1/YyWW9dk8yAlADclQj1GimD
	 mCGZ31FvaNvbZ5nUIfmAxxjQrt2q1IvebWESlJc8cK/YZ9oxDlfq8pOtpOQc/KNXolA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Z2m0pFG4sLQAVJ/QaNRJo7/lWF29OkdYxhR/H5Lb7jw=;
	b=LjvV8p153RBiSlti+YhFhuDyBMVL1X+gQHHASSbWBp7Rhhs4pS8UZX2xOZKGLXuKnAFl
	 fOH58R4eehOaf6f/RgzRQxCpXo6f4cll8iqTDY/21XpjIF7nNu9CAzh+M3hSOs1QzfXVF
	 sGI0ff6q4E2m9EAOdcQkXJKx1aeVZDVXxbDwpzubDb95cspd/UUlggzKyU3WL1BjDc+/X
	 tGM8/nimnC1M/mCYb2WRAbzr0XG1DVfg5Pxu3DUeneUwp6DrpXYfQAh+ofUn7VmEIhuWZ
	 /64V/mCT9Ia6lgLmEaU+FX88kTj0aIjl16a24mHQgN0kChP03Jz4KEp0H2Q2dJ76XTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TNu8uL+f;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673388;
	bh=Z2m0pFG4sLQAVJ/QaNRJo7/lWF29OkdYxhR/H5Lb7jw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mCwhFzEn2m+wYTq5OZg4zcvHQe4MCdIxKDA4qkweJMzgZ+tLRSUyCTCtbrSi/l86O
	 4O0NAtpypiUIHB6IPExMAqsL+FhQI1GkNYFxu2xer500nU7m/s4d1fyTgz+llOsNnq
	 +py+jxGUpqtlyNE+fp+lF44oDSuJK+e4CH7O/v5SpCbZf7a5ObxH3KlwPlbrSjzvFZ
	 QAXzje0cp0KG2wDAOyf1rVUDy0V7yMMkz5MWbxS0H0i+/W4WxFmAqBwLf7DrJ2Hbpc
	 cc76K7irhlJ3L/sgbdMIGN5UqFnPE9ZbUvPxabCUwx47vXBGx7ljUQkDF4pYeQwA86
	 AlAbp3ZIQn57w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DADA66068F;
	Sat, 19 Dec 2026 09:43:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C369E1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A99C960690
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dLvp-RNyeNoV for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3ADA960663
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=TNu8uL+f
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3ADA960663
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:04 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ec2361c706so1631500f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673383; x=1798278183;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z2m0pFG4sLQAVJ/QaNRJo7/lWF29OkdYxhR/H5Lb7jw=;
 b=TNu8uL+fDTpxvHhZStvOLbN6rHxCHHg5udeSGxddO0M/UlrW/6jzOQHVkl6R1A2NCV
 8cVGWqQ9uSgnHyHiTVwdVLGAawIsK0pPu7iezuzSq7KQSfwXa6hIXJ6in9iyUs3CNTGw
 Zh58524nBCgrk1e09cLQbTNB6h2vBST5mX7GL1z3qd1fL+CblwTW6nDmLlKqhBeufHfz
 48r0gCgk8wuzGbuRArXChvm8HIiAJ3haF3Gh2zjj8U2yHun/SWUj+LdIFy0fq7uwMSVp
 cGDzqAwFfMG8oW3Ups0E6G8FdpolgETf/+ChRJ8j7vQtvyz6UdPiQYMxGi+OTMoy0TeU
 fqdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673383; x=1798278183;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z2m0pFG4sLQAVJ/QaNRJo7/lWF29OkdYxhR/H5Lb7jw=;
 b=pWd6pyTV9N87CDV0gtbTBAK/cOdjl/SVR2/riDXEQgRnCLWG+YqXVF1PhGgLuUV2rm
 YS88AP0uic22lNFsa6DAUbXtORVkO5KeMI4Mm1RL6r6XvkojKs+dbQlbuRnV2ZjCGD/r
 zv3JjxtRfn4ofLbP6QwHHjQNXb8naUieCeJL7VclLRqsdwye8eIjxsWIoQOYjtaRfigs
 g7ROjiDRnpvjPWsbboY8N9Pqdgr+iM9qhVHfXBkDvIVwwVNkp+xCqJP7N/hpHT667YBN
 zEYQoRIK5QJAiwIW9JLc/zE7MidhxaBC3PeLzcCLFOcwsekeBZ/V73a96zLdZiwHzFa6
 JGrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEKUf+z1q2tVB31XmosU6gd7nrx3Z1jrD5PkVqNITOYjJX5Td0DsqaIk5d9mhBVXcASC8Xhayw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFJejefCDsA5CXHtQ2lhlSnw3fDPV1eK74tLk0k3NM5WNxRmOWL
 XF8FbE8k4X7g2NxJdw6IkAzXnQ7HakY9jMCZv1PEOtwfZTVgXoFS8S6c5S6OT63k4rE=
X-Gm-Gg: AZFdTZfPz5A3JRC8cFjVcNHocw8E7p0dyCfk1UVwebAwzOj3DbUMy4Wviiwnds6U4oq
 S0AHMgahsUQXIggKtsVhzu4lo2Lgxa3QngXVG1UvlB5D258hCM9Wf2Q8iFytZ9jO5ZI0DoD50AW
 atQGCJ9yAzKHDeK4cD8BKkXCk3ISumzprsGuLLA4D3d5c2qzxfamIl9/BA+FtB/Uujh6aL3PPnA
 awbxt7/kYkJWr1/F1m13Xsl/m4/TENuo9+mc+vtYcauvSOhxXJSvhcQvXB1RLYK29VzAqBF9MGW
 xK8mXz1/qD3lQ+IWLzYm0Okl/ErU7Ms1hTWJfce2Y/0XNrUHzdpn82+CWmPgxQeZWm955RmBFkn
 msJ3kEotAMsWQYac3D/u9On6OBkqQ3/N/c01y5OVbwdy/je7nUiIg+0q/z/ApsW182ZCp2nKa56
 NJgez0s08wrNswTydxUYdWVvyOdR2hj5T1oZM3TmLpLkwYDoloN5M+QwRJnc964nsSsa4CWhc4w
 lexG8qEurxUk70MN8/qCedY8/vSjvyaCHw6d8i9bphVIJl/XSdALs5ug2paDvrHs5LcDEdUUH/R
 gOIuy4AuOdQv/udXDFqCFQBssjTcowziOQ9IIJf3Qo1AdoR7tPM/RkDR4YcYwzIQxrFkKEYikAN
 +n6drPeFHx4NAbP3tvknj6DH/2hVEs5oumH43iww981cWRxEVsZ25mAdHhmSIZgiJTEVgb6DLp5
 0TCBVki2CjS0Zclfadape9kDDWau3zPJQj40nwbWhDnkxxZKzDgiu9COLM72860GUGUzZBGfjFB
 PO+fo6Yt2FAHDYKze2cxfVA4v6Eq5Y7LC1Ae3evu7DzTZ0DFmsV16gtOMyBFr5DTfNjVMqv612h
 a5/lvb5iPmlIW67eRYwhyQFw8/IWogIybkA8+nlM8LFoUiosNzy2awvta3NyvlVuMplyDkmJioE
 EPminLkaHTumqGGvbkXs8Oz2raKg6aLXnMSs7XG0KXKHZD3y+cNZCZVCEyoTP9jhweKnOcyqWgZ
 bjQTuQwDR2Xs/KTv0LJkAYK4BoNFxyuaY=
X-Received: by 2002:a05:6000:2485:b0:4a6:bc53:2466 with SMTP id
 ffacd0b85a97d-4eef68e8c04mr1510767f8f.16.1797673382877; 
 Sat, 19 Dec 2026 01:43:02 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:02 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 04/22] efi_loader: Add a directory for the EFI runtime
Date: Sat, 19 Dec 2026 11:40:49 +0200
Message-ID: <20261219094219.1582403-5-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We currently use __efi_runtime(data|rodata) annotations for code and
data that must survive ExitBootServices(). Nothing prevents annotated
code from calling into the rest of U-Boot. That's ok for the lifetime
of U-Boot, but after the OS overwrites it, it leads to runtimecrashes.
On top of that adding new functionality (e.g relr relocations [0])
comes with its own set of problems, since it's impossible to keep
the runtime relocation data during compilation and we have to manually
build them during compilation.

Another problem of the existing design is that functions can end
up in the wrong section if they happen to have the wrong name.
E.g, efi_runtime_relocate ends up in .efi_runtime instead of .text_rest.

$~ objdump -t u-boot | awk '$0 ~ /F/ {print $4, $NF}' | grep efi_runtime_reloca
.efi_runtime efi_runtime_relocate

This happens because the initial object looked like this
$~ objdump -t lib/efi_loader/efi_runtime.o | awk '$0 ~ /F/ {print $4, $NF}' | grep efi_runtime_reloca
.text.efi_runtime_relocate efi_runtime_relocate
and .text.efi_runtime, matches our linker script definitions for runtime
sections.

Add lib/efi_loader/runtime and move the runtime code there. The final
goal is compile efi_rt.o as a selfcontained partially linked object
which emits PC-relative code. Eventually we will be able to get rid
of code/data relocations needed during SetVirtualAddressMap.

So let's start moving some functions and compile with -fPIE and hidden
visibility, so code references are PC-relative and never go through the
GOT, which lies outside of the runtime region and prefix the objects
sections with '.efi_rt' The linker scripts collect the .efi_rt sections
into the EFI runtime region, next to the annotated sections until all
runtime code has been moved.

Start with crc32(), u16_strncmp() and u16_strnlen(), which the runtime
needs and U-Boot proper keeps using. lib/crc32.c and lib/u16_string.c
are built a second time, with the flags of the runtime, and their
symbols are made local to efi_rt.o so they do not clash with the U-Boot
proper build.

[0] https://lore.kernel.org/u-boot/20261125074122.1965495-2-ilias.apalodimas@linaro.org/

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv8/u-boot.lds         |  5 ++++
 arch/arm/cpu/u-boot.lds               |  5 ++++
 arch/arm/mach-renesas/u-boot-rsip.lds |  5 ++++
 arch/arm/mach-zynq/u-boot.lds         |  5 ++++
 arch/riscv/cpu/u-boot.lds             |  5 ++++
 arch/x86/cpu/u-boot-64.lds            |  5 ++++
 arch/x86/cpu/u-boot.lds               |  5 ++++
 lib/efi_loader/Makefile               |  1 +
 lib/efi_loader/runtime/Makefile       | 43 +++++++++++++++++++++++++++
 lib/efi_loader/runtime/visibility.h   | 13 ++++++++
 10 files changed, 92 insertions(+)
 create mode 100644 lib/efi_loader/runtime/Makefile
 create mode 100644 lib/efi_loader/runtime/visibility.h

diff --git a/arch/arm/cpu/armv8/u-boot.lds b/arch/arm/cpu/armv8/u-boot.lds
index 231ab28b50cd..60142d94ba8b 100644
--- a/arch/arm/cpu/armv8/u-boot.lds
+++ b/arch/arm/cpu/armv8/u-boot.lds
@@ -31,8 +31,12 @@ SECTIONS
 	.efi_runtime : {
                 __efi_runtime_start = .;
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
                 __efi_runtime_stop = .;
 	}
 
@@ -110,6 +114,7 @@ SECTIONS
                 __efi_runtime_rel_start = .;
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
                 __efi_runtime_rel_stop = .;
 	}
 
diff --git a/arch/arm/cpu/u-boot.lds b/arch/arm/cpu/u-boot.lds
index 98b0306f3b21..5b321894e3da 100644
--- a/arch/arm/cpu/u-boot.lds
+++ b/arch/arm/cpu/u-boot.lds
@@ -46,8 +46,12 @@ SECTIONS
 	.efi_runtime : {
 		__efi_runtime_start = .;
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
 		__efi_runtime_stop = .;
 	}
 
@@ -150,6 +154,7 @@ SECTIONS
 		__efi_runtime_rel_start = .;
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
 
diff --git a/arch/arm/mach-renesas/u-boot-rsip.lds b/arch/arm/mach-renesas/u-boot-rsip.lds
index c5a74f8a608a..2194886348a3 100644
--- a/arch/arm/mach-renesas/u-boot-rsip.lds
+++ b/arch/arm/mach-renesas/u-boot-rsip.lds
@@ -46,8 +46,12 @@ SECTIONS
 	.efi_runtime : {
 		__efi_runtime_start = .;
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
 		__efi_runtime_stop = .;
 	}
 
@@ -152,6 +156,7 @@ SECTIONS
 		__efi_runtime_rel_start = .;
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
 
diff --git a/arch/arm/mach-zynq/u-boot.lds b/arch/arm/mach-zynq/u-boot.lds
index 2a8e3399e0bf..99000d84057c 100644
--- a/arch/arm/mach-zynq/u-boot.lds
+++ b/arch/arm/mach-zynq/u-boot.lds
@@ -25,8 +25,12 @@ SECTIONS
 	.efi_runtime : {
 		__efi_runtime_start = .;
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
 		__efi_runtime_stop = .;
 	}
 
@@ -56,6 +60,7 @@ SECTIONS
 		__efi_runtime_rel_start = .;
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
 
diff --git a/arch/riscv/cpu/u-boot.lds b/arch/riscv/cpu/u-boot.lds
index c299c00fa298..4e5ccb79a571 100644
--- a/arch/riscv/cpu/u-boot.lds
+++ b/arch/riscv/cpu/u-boot.lds
@@ -19,8 +19,12 @@ SECTIONS
 	.efi_runtime : {
 		__efi_runtime_start = .;
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
 		__efi_runtime_stop = .;
 	}
 
@@ -55,6 +59,7 @@ SECTIONS
 		__efi_runtime_rel_start = .;
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
 
diff --git a/arch/x86/cpu/u-boot-64.lds b/arch/x86/cpu/u-boot-64.lds
index 0c353c5d7401..fe64c54e407c 100644
--- a/arch/x86/cpu/u-boot-64.lds
+++ b/arch/x86/cpu/u-boot-64.lds
@@ -24,8 +24,12 @@ SECTIONS
 
 	.efi_runtime : {
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
 	}
 
 	.__efi_runtime_stop : {
@@ -64,6 +68,7 @@ SECTIONS
 	.efi_runtime_rel : {
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
 	}
 
 	.efi_runtime_rel_stop :
diff --git a/arch/x86/cpu/u-boot.lds b/arch/x86/cpu/u-boot.lds
index ea070acd6a15..c06cd8eae990 100644
--- a/arch/x86/cpu/u-boot.lds
+++ b/arch/x86/cpu/u-boot.lds
@@ -22,8 +22,12 @@ SECTIONS
 
 	.efi_runtime : {
 		*(.text.efi_runtime*)
+		*(.efi_rt.text*)
 		*(.rodata.efi_runtime*)
+		*(.efi_rt.rodata*)
 		*(.data.efi_runtime*)
+		*(.efi_rt.data*)
+		*(.efi_rt.*)
 	}
 
 	.__efi_runtime_stop : {
@@ -64,6 +68,7 @@ SECTIONS
 	.efi_runtime_rel : {
 		*(.rel*.efi_runtime)
 		*(.rel*.efi_runtime.*)
+		*(.rel*.efi_rt*)
 	}
 
 	.efi_runtime_rel_stop :
diff --git a/lib/efi_loader/Makefile b/lib/efi_loader/Makefile
index 567db518a8fb..d4cd69c3eb71 100644
--- a/lib/efi_loader/Makefile
+++ b/lib/efi_loader/Makefile
@@ -58,6 +58,7 @@ obj-$(CONFIG_EFI_VARIABLE_SF_STORE) += efi_var_sf.o
 obj-$(CONFIG_EFI_VARIABLES_PRESEED) += efi_var_seed.o
 endif
 obj-y += efi_watchdog.o
+obj-y += runtime/
 obj-$(CONFIG_EFI_ESRT) += efi_esrt.o
 obj-$(CONFIG_VIDEO) += efi_gop.o
 obj-$(CONFIG_BLK) += efi_disk.o
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
new file mode 100644
index 000000000000..859d4f5840cb
--- /dev/null
+++ b/lib/efi_loader/runtime/Makefile
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Everything needed after ExitBootServices() is built here as position
+# independent code
+# Copyright (c) 2026, Ilias Apalodimas <ilias.apalodimas@linaro.org>
+
+# Sources U-Boot proper builds as well, built a second time for the runtime
+rt-y += lib-crc32.o
+rt-y += lib-u16_string.o
+
+# Symbols U-Boot proper defines as well are made local to efi_rt.o, so they
+# do not clash with it
+efi-rt-local := crc32 crc32_no_comp u16_strncmp u16_strnlen
+
+# Position independent code, which must not depend on anything outside of
+# the runtime: no stack protector guard, instrumentation or LTO
+ccflags-remove-y += -fno-PIE -fno-pie -fno-pic -fpic -fPIC \
+		    -fstack-protector -fstack-protector-strong \
+		    -fstack-protector-all -mstack-protector-guard=global \
+		    -finstrument-functions $(CC_FLAGS_FTRACE) $(LTO_CFLAGS) \
+		    -fsanitize=address -fsanitize=fuzzer --coverage
+ccflags-y += -fPIE -fno-stack-protector -fno-lto \
+	     -include $(srctree)/$(src)/visibility.h
+ccflags-$(CONFIG_ARM64) += -mcmodel=tiny
+asflags-remove-y += -fno-PIE
+asflags-y += -fPIE
+
+quiet_cmd_efi_rt = LD      $@
+      cmd_efi_rt = $(LD) $(KBUILD_LDFLAGS) -r -o $@.tmp $(real-prereqs) && \
+		   $(OBJCOPY) --prefix-alloc-sections=.efi_rt \
+		   $(addprefix --localize-symbol=,$(efi-rt-local)) \
+		   $@.tmp $@ && \
+		   rm -f $@.tmp
+
+obj-y += efi_rt.o
+targets += $(rt-y)
+
+# lib/<name>.c built with the flags of the runtime as lib-<name>.o
+$(obj)/lib-%.o: $(srctree)/lib/%.c FORCE
+	$(call if_changed_rule,cc_o_c)
+
+$(obj)/efi_rt.o: $(addprefix $(obj)/,$(rt-y)) FORCE
+	$(call if_changed,efi_rt)
diff --git a/lib/efi_loader/runtime/visibility.h b/lib/efi_loader/runtime/visibility.h
new file mode 100644
index 000000000000..33d8bc1e3544
--- /dev/null
+++ b/lib/efi_loader/runtime/visibility.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Force hidden visibility for everything the EFI runtime declares.
+ *
+ * The runtime is compiled with -fPIE. Without hidden visibility the compiler
+ * may access external symbols through the global offset table, which lives
+ * outside of the EFI runtime region and is not relocated by
+ * SetVirtualAddressMap().
+ * There is a way to inform the compiler that such symbol
+ * references will be satisfied at link time rather than at load time, by
+ * giving them 'hidden' visibility.
+ */
+#pragma GCC visibility push(hidden)
-- 
2.53.0

