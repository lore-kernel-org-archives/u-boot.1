Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA08A606A68A
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 15:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h6Uhq0HX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnyLw0yj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0D348071B;
	Sat,  2 Jan 2027 15:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F1b2JaWN2-Q9; Sat,  2 Jan 2027 15:31:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EB0EA80742
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798903902;
	b=UpfOB7XY7a/gXVAggZSxh1uInDjlJivJ0votT9ijaw8LTSdySLAYhJpDQzWzEGsqpi6T
	 i6ZESXGbJNRks3lOODCYz8u/Kipv7hmGsf6NVEislWJ5B7NTOt0f3ZcccS3qwBfZPPpz1
	 dT2IOGw43UqKIfIKM7AJgTePo6CeIRzrSuMN/b0Z3w8Np5JgcoLHz5/JErMPw8yJAFJKb
	 eYSNnJIqyy6tmI7dI3IId6g1e9uESsN5q22Ym4EeuJhBETn51XmyDU1BHoqi79IIYZfQX
	 ij/QvgtI7wvpI5lBbXM6sh4Q3QfOWgbCyjkMBjeHTsHQu8Tsac9Uy88PuqPyYPW1Frw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903902;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=owcDyWSjJ2meWRAMcVkwdqZ+NJWvhA10RDQzAiWuMcI=;
	b=E9PbE7SfVopPAiiz0T7LMSQG7AatHo0SwBohx0nPYn8ARERbJVnukvH63MjyC39Wdum6
	 U2E4py/b6Ut27xgRmNcFlck9q08tCIsfAX8TyZs+vL74dEh2i5ti3zonNOefim6fdNtJw
	 naqmZO4Mbi4GfoZhQFZ5rq9zfvHy+jLjUzyhwyXF5IxjROKGHsofz6We0smvc1yzg1Hge
	 6WHqktqnqAL9oBBY3Dhbky9S5G3HVlU70zyxfWSds3QgQDYPyGqBMQvS+/7N6aA9LdQDG
	 7xSV2t4l40EchIYfzP1JYGF0pnfF/A1K0nEPIsPmVFL5+4jcuW8XacCcauzjhYdELuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798903902;
	bh=owcDyWSjJ2meWRAMcVkwdqZ+NJWvhA10RDQzAiWuMcI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=h6Uhq0HXBK1dSJQjwTvuvnbls16bwzCNRRFaIaCrZrbAZx2jEE+fJ+ShQ+KTN0Fxs
	 wjNy0f47cKj3LFqCTKY4SKUupbIDNUloY/43Dr6AsJP2TN4jdhcwbaF59DrTwckSHk
	 s4l2EpIlNXfI9dy2+8EJyRd1PyfFbMVGlB3fha3aGK9kKyPYx868d+calJpMxDajbG
	 9OqiSHzpwFwTdq7aYpyNB+X8dZFFHOqfcFkMoj8ZShje6eJY/xFuos+ogGeSJbQTkY
	 1IcR6qChtcM4UkNufa6j0p0JZveK4frt4Sk+RYAVsu+IzwpHCn+3MnG9YWPQQpqxBL
	 4yZ0VnG8S7liw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB0EA80742;
	Sat,  2 Jan 2027 15:31:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B9EA8DC7
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 14:03:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9FADB40081
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 14:03:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F7oE1bGVpim7 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 14:03:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C801E40073
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=daoen.zeng@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FnyLw0yj
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C801E40073
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 14:03:29 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38af265f23cso20925752eec.1
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 06:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798898609; x=1799503409;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=owcDyWSjJ2meWRAMcVkwdqZ+NJWvhA10RDQzAiWuMcI=;
 b=FnyLw0yj8NjrbnMdFVs+GM7N5/fbbSKcRlDuB/fyU9oulL8716kvxiI5Uk6G2GxCY+
 xT1Xchx1OVmfYKlh5LZ8C21cb/++rMGUwxnRSHIiAn76pYcaSXnVLZv6tN8JqLnTjNwj
 cnj9R91e+/Frxd8EuKRvWLKPFs2w09W6VtFyH3h1FUfE04RVg9uf1ZsRQKbZm130qjRv
 /TTK3o2ukLW4/aDjvQ4RIgYQ+B6RlzwnOfwks3RX9R+M8GXtgfSm7jbi7oZgUaza1GsV
 ljR7JwphCoQYzhZ+69buYFOYvO7bUOX+NXrw5zck8JXpumBN1d98UXnS5N22cZgVwOZ+
 8pNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798898609; x=1799503409;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=owcDyWSjJ2meWRAMcVkwdqZ+NJWvhA10RDQzAiWuMcI=;
 b=Ua+Wi+YP0JSOaTQKSWEpbw9Te8IF6LAKhs9hlQB4qqpqWdKUvT/P8Z7+yYyonjwj2u
 ihPc8g8VFhgZPAExWtJfcSpJYvfoLPguGxEW6OmYmAbFzlJLAPhtZvjVvysV/RCzBoFg
 Dp1a0AAxxiHbUb3CCpk3F3jsT9H7HP9RT/u5aFjqFk4UztY98dxUKE5SRT9+04WQDLuG
 pLdbIK4ZFR6MyqNFqiJlDSemvn4N9Wf8JkaCpC3a7TJ99ayJF2wN55TO+lc/UXj9DoWu
 wmQeHUJQNVeWuUoK6PD+ZQmobRVx3f9D4FW/KDpTg3e1icI9a3yCNmjugH/LaIz5ZsfW
 tchg==
X-Gm-Message-State: AB4q+uGyg7bPfKmF28/pt+Q+1qxprq0t4ixr16uuXPCPDMN3WMbIqgmH
 0udioB14ElVqC3cO0ItOmkpi7vVsZOuOq5ADYt68k7Ju8u3BuoV5RICrYeubDw==
X-Gm-Gg: AZFdTZdC5o4IJAVDI/hXvvH5/IonDB8qt+KEbN000gvto41ri/FGbDYrF9GPaa7IfrQ
 tfWth1R2pl8Rw8NyDkcKgiza6ax2eLi/003qpNEbBauonnOOCG07Nczc6P1oCGGE1RXHO6aNZ8F
 cbGY9U358Ny55ztkMA7LV3Pujk0+q+U/AETZUWTKPuuJPIklsd1M+PNM6eT8qMgybpqumxWPdZO
 vfNHQf+tbSu6ayKBiqb39NGaWsG+VQfJvS11efedcbrTwBPNBdiriI87h96HZWrcD473ElT+oxX
 ygCm8qOyWsv/sN/o2Gt6QAiGi/qrezICUX2+ZUPmcU1g08plciGhinQv3J3GZ8QKm10M3jxouvZ
 fQAdETWNCrYtuyrFmSXNv67h5FGG2qH0AhxOvql1U8em6QpGu4m3WlaI05P0HdBGtjysnJ80MHX
 jXVIDOwzkSo68Xrxb8jtob66JcqMMDpzyNDFMJa24RUAGVdr0z0L/zS/n312e0ht1akpKkMWZIJ
 CBiz4ELm8hQboYdVkwaJcEMh7Mq8ZkPipT1mBKYdoKW8aXgK7f/gSYO1qK13/YDVk/4EZS9wX60
 JmEEDUIq3UN1JTRRt3FvVt7moa+G+IDscxxBgSZzJ8fHA4zazeLy9Drv4wgYr12Nxm2GFmE3peH
 ewwaVjWN3osYbzL3DZp4iWA9gSH+LaXAJpw==
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id
 5a478bee46e88-38b277ec329mr52655010eec.22.1798898608504; 
 Sat, 02 Jan 2027 06:03:28 -0800 (PST)
Received: from localhost (2607-8700-5500-fa9d-0000-0000-0000-0002.16clouds.com.
 [2607:8700:5500:fa9d::2]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d075e9350sm93685625eec.23.2027.01.02.06.03.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 02 Jan 2027 06:03:28 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Nathaniel Hourt <i@nathaniel.land>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH] riscv: spl: Place the GOT before the appended device tree
Date: Sat,  2 Jan 2027 22:02:27 +0800
Message-ID: <20270102140245.2702-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 15:31:40 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V SPL linker script does not place .got explicitly. LLD can
put it after _image_binary_end, so fdt_find_separate() looks for the
appended device tree inside the GOT. SPL can then fail before the
console is available.

With qemu-riscv64_spl_defconfig and LLD 23.1.8, _image_binary_end
was 344 bytes short of the end of u-boot-spl-nodtb.bin even though
the 8-byte alignment check passed.

Collect .got.plt and .got before __u_boot_list, as U-Boot proper
does, so the GOT is included in the SPL image size.

Reported-by: Nathaniel Hourt <i@nathaniel.land>
Closes: https://lore.kernel.org/u-boot/9c0038ed1494e9f293bf4faaf5e66ed8@nathaniel.land/
Suggested-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
Link: https://lore.kernel.org/u-boot/bf0cb1a8-2cdb-4f5a-83e3-a9d1101b9aff@gmx.de/
Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 arch/riscv/cpu/u-boot-spl.lds | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/cpu/u-boot-spl.lds b/arch/riscv/cpu/u-boot-spl.lds
index 35de28db8f3..7534f03542b 100644
--- a/arch/riscv/cpu/u-boot-spl.lds
+++ b/arch/riscv/cpu/u-boot-spl.lds
@@ -33,6 +33,10 @@ SECTIONS
 	} > .spl_mem
 	. = ALIGN(4);
 
+	.got : {
+		*(.got.plt) *(.got)
+	} > .spl_mem
+
 	__u_boot_list : {
 		KEEP(*(SORT(__u_boot_list*)));
 	} > .spl_mem
-- 
2.98.0

