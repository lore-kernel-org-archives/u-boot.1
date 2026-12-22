Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C26A606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 22:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gmcy96SO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE27A40635;
	Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FiCt7nEhhJmh; Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0928F406CA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797978048;
	b=d4yz7vN3iUh692rukI+U09qByRZEx19/d8XtTuLGGQI3dWkL96Z22wMs5glLoFswqXw2
	 fwr4SHNyRJa1ozvu+fduhl9l/fFXGdqyPgdAMHa129CUDgdH9/4f+iyO5GlqOSh/Fz6ho
	 zlU3eD8oPpJNflqzv+MsByvNsYAUmoYBpnIchhg8rHdNqXyXch8XwRJfMJA66D7VXiWZb
	 RdW9goM/3JaUqY5ZuY+5bFhdJXui8UDA8jydAFepE9vIIyVUGGvO2g8LXNRA9n1DhMN59
	 gkNUOZEfy3VzfAwyw9UfudQZW7Q+rxhP+aDnMPyEkUuTVsdwJCwfXUDbwpU3trMaSWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978048;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kXnwhHPG5biC6o2+JhyltsNhZH0TC7+lI4VqdqU8O0A=;
	b=gvk2dNyHiQxnWYL0Klyt9qyHipfQ+E0s/WBsTZLKTHJeI+y6CjW0+0hkT/Nnx40cXi4j
	 PgwHZV1NZRVA5lCQ10l2kOMICLf6NJxSbizHtT46lNp4OT2wr6rRr1pBvRBKV3MaXGPsU
	 wJg553z5ZHDuyPMe0MfKZz7KTHCLGMHSAdrZa4kdzZYhpCHaPwFtDiEGnSzVrFmgnMXCR
	 DcAyr5xFGIsOjqAGaxl5z6QysIGc8L+eTkubcgXnCkZZ2rWM9nBoWQE3w+EjN9MSQONqB
	 74bQF7169YOvEzHy7bWYS7Uk3H14yC5/jcRHdcTKhlku/R//EOVnh/t3Mre8++7VkbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=linux.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797978048;
	bh=kXnwhHPG5biC6o2+JhyltsNhZH0TC7+lI4VqdqU8O0A=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gmcy96SOm3cmUrGQtyRPdTDm+duzqigZ/QruhDAxtYQnl0otCDDcu+ks2wqBNZlr2
	 1wVrq1P0mEK8hNT8nXIQpqg+LeroDtU5A8ALspC4NMg6HSl9FgKh/mSX8SstuKfjp0
	 spK9Gnz6GKlX60FXx+QCn0atacM2COrQK7tYJINDbaPyewNEDB+0J1lvlvmxbGB0Zb
	 Huic5UVHNMpnqtWo+HJK7D+gOYpBqp3SGUh3md/JOT6aE8ZHIWcjmhetjLumKoKY4/
	 rcszhUZnz4nvbF+rbH2TJoVNLgfYVCB5BT1V7VEhL1R9uJZNX76RddDKNTVg6XOacZ
	 00XTzFG0FLMFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0928F406CA;
	Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 33D9A6C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 11C6F406CA
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yj8TngY5IfS1 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 22:20:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D946F40635
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.128.49
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.49;
 helo=mail-wm1-f49.google.com; envelope-from=tanurelinux@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=linux.com
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D946F40635
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:45 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so7849115e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:20:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797978043; x=1798582843;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kXnwhHPG5biC6o2+JhyltsNhZH0TC7+lI4VqdqU8O0A=;
 b=f722daCsX9n4jMOaFr7KOIp0r7VyURmb4S0iQuhVLqSZ08cTcd58UFS+/risgQCFDi
 eGOdgvgQXdOBftu860wk43n/FtWLczXnRzCe3wPnDMqNteRD4TzHiRChspzMkxptf4NV
 0EmOfUVoXgPNYpo+pf6du71AaQxXs1CfdQw8ldEzax/mFNbxlCAo1DTpD/U2EwnodjNQ
 skBjO7R1qwjBJTkWboLF5iJ5rWY1g3fkx6HN+FXmrqEjwYvvnRRixiH1Tc64w+3eZ9nk
 G0gj8SrU2KDXE2e7C8iBHUJlSwNUdK+VcfViAN0LgYb0W0UoU1LuGOVKe+PuDlKV8t5o
 6VPg==
X-Gm-Message-State: AB4q+uG355rLuVlA3Y0DmnPGx3GM4Tw4azp16au+VBQMPG3JePjk5q1T
 DZORFLdSG0qMAvISqmISt/+i3DvqTZuR01+uAJkqmS336ZeLUhdaO6X7nEC4v5fK
X-Gm-Gg: AZFdTZfNG4I8brimxmZ7Ez6x5gcyKb4SdKEitnrxkWIciyFx8zd8IweoY692pjo2yRC
 ajBkVL6HfHh4YW8dzeWwoUf7LFRpFazQt2FLRBz6s83hpDtBa2JEGNXqgUI+0Vt/7QIFqQmuGB8
 Iez57FPfvw/emFa3iMkvWKtKquNWvmDVreELzIBTMIWsvKmvjdVRrM6mIAtPxpF5SJgaM1sQtjY
 66OrIWgNSv5qtUYjxebSAST5N8UHCE/YmWD3D9wcMewPWJOXMMGTZeYJBtT/N9tX4j7i+nFsNhb
 0jUx9CCSYYL/UQ3gb0pFSwBdObHMYh/bIHyMMYnU7D3dYYutg/OR2dLgu31ehF1KAjjwHZCWb4q
 bnlJSXG6dz46FSdDfISdr2zEMYI+cP9ujf/IyAtP10zJxQKMRbaW2WDv/URtau2RRGUIJ/e43Kp
 kFeWcyIRnzSVwK7uWelnbOe3HozeSnktKX/F+JOOCGQ7CiVvIW5qmmO8SfbynYKiu3fAQ5aPLZw
 hWbM4d/NOk+cqwscarqKwcGO1YePLAzsPi07f02y0hHe7odd/x+sbMVOo+ILDIL8JbjZfreeeth
 c3HuIM6CqOVaBXwe0T8dhm0c4ASmYsPqAvhUEVCqxb4GTzGtmmctFr7gGrFF+atRq1+fy0LezVK
 qZHrmE20wiOM9BDdlFpAyAiWdqSVmyJVbwaLCL8AhDlodsA==
X-Received: by 2002:a05:600c:6748:b0:4bc:1564:93f6 with SMTP id
 5b1f17b1804b1-4bdcf8ed809mr56446465e9.35.1797978043422; 
 Tue, 22 Dec 2026 14:20:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm289335375e9.4.2026.12.22.14.20.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:20:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: u-boot@lists.u-boot-project.org
Cc: neil.armstrong@linaro.org, sanderson@brivo.com, trini@konsulko.com,
 ilias.apalodimas@linaro.org, funderscore@postmarketos.org,
 u-boot-amlogic@groups.io
Subject: [PATCH v3 0/4] Add Amlogic T7 (A311D2) and Khadas VIM4 support
Date: Tue, 22 Dec 2026 22:20:38 +0000
Message-ID: <20261222222042.142681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the Amlogic T7 SoC family and the
Khadas VIM4 board (A311D2): UART console, DRAM and PSCI reset.

Tested on a VIM4, started from the vendor U-Boot: console, MAC address,
reset, and a Linux boot that sees all 8 GB. The cold boot from an SD
card was tested with v2 only.

Changes in v3:
 - rebase on next, on top of the S4 and VIM1S support
 - patch 1: match the T7 UART only, the S4 UART is supported upstream now
 - patch 2: drop boot0.h, now upstream
 - patch 2: pass all DRAM banks to the OS, not only the first 3.5 GiB,
   and keep U-Boot allocations below 4 GiB
 - patch 3: use the MAC address from the efuse, and enable MISC_INIT_R,
   without it the MAC address code never ran
 - patch 3: add the missing file to MAINTAINERS
 - shorter commit messages

Changes in v2:
 - move the T7 register and reserved memory defines to a new
   asm/arch-meson/t7.h header
 - shorten the MESON_T7 Kconfig help text to match the other SoCs
 - drop __maybe_unused from meson_init_reserved_memory(), the
   parameter is used
 - move the SoC-level bootph-all properties to a common
   amlogic-t7-u-boot.dtsi
 - drop CONFIG_SYS_PROMPT from the defconfig

Lucas Tanure (4):
  serial: meson: add Amlogic T7 UART support
  arm: meson: add Amlogic T7 SoC family support
  board: amlogic: add Khadas VIM4 support
  doc: board: amlogic: add Khadas VIM4 documentation

 .../amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi |  16 +++
 arch/arm/dts/amlogic-t7-u-boot.dtsi           |  14 ++
 arch/arm/include/asm/arch-meson/t7.h          |  19 +++
 arch/arm/mach-meson/Kconfig                   |  10 ++
 arch/arm/mach-meson/Makefile                  |   1 +
 arch/arm/mach-meson/board-t7.c                |  73 +++++++++++
 board/amlogic/vim4/MAINTAINERS                |   9 ++
 board/amlogic/vim4/Makefile                   |   4 +
 board/amlogic/vim4/vim4.c                     |  29 +++++
 configs/khadas-vim4_defconfig                 |  27 ++++
 doc/board/amlogic/index.rst                   | 119 ++++++++---------
 doc/board/amlogic/khadas-vim4.rst             | 122 ++++++++++++++++++
 drivers/serial/serial_meson.c                 |  40 ++++--
 13 files changed, 413 insertions(+), 70 deletions(-)
 create mode 100644 arch/arm/dts/amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi
 create mode 100644 arch/arm/dts/amlogic-t7-u-boot.dtsi
 create mode 100644 arch/arm/include/asm/arch-meson/t7.h
 create mode 100644 arch/arm/mach-meson/board-t7.c
 create mode 100644 board/amlogic/vim4/MAINTAINERS
 create mode 100644 board/amlogic/vim4/Makefile
 create mode 100644 board/amlogic/vim4/vim4.c
 create mode 100644 configs/khadas-vim4_defconfig
 create mode 100644 doc/board/amlogic/khadas-vim4.rst


base-commit: 401312d45ab18790d5b97ebaa1ea754cf004a1c5
-- 
2.56.1

