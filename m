Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14653606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gry72/AX;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=N/O+eIz5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D835940730;
	Mon,  7 Dec 2026 16:55:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lkCKM38F-OOv; Mon,  7 Dec 2026 16:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DC3A408A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662549;
	b=rjJOnGjCbu0JGqQf3+jQn6wclRe263xDhb8iQPbadhx/JPrPvw7CwCqrvi0fD6Z7X2/P
	 2qktc/wlIOExdilS5OfVeSoBeE/Z/VhXLvL3lozLo6JiMIZ/YUdGaB8ElS0wJiBlOmVhG
	 h7CIt2Cm5uz4R9FIKHG9fpDg6sWXXcRKPoGRUe7BtBy8aUylHOfPjLwOfcc7H+d2SyyvL
	 2HELplUFa0JqhKl9x0zBp1uoj49oR98FCOowp46QRRSr3hR+EXISixNgfaG5WZ8L2xxoI
	 uJnKIIq0LSWOL1YZfvwFO4pIeFJergNPY8M/vCmuW2EbTY6PjS9e27QYFrfG8bRWaXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yy/Sz6wUkuOcL256s3ZmLQMSf4zn9rfM7jfrHfkj0PM=;
	b=U8RGPf7cH8PUDzTPgkFBbkVTnL1wVMfohL0whnVive9zVGQWLCGiZmnG98xnBUfdqzGo
	 74/2dzZIOo4ntqQ86RrPLoO46fSUx0As2kyfx+9h4ZjtAKiY0smuFE/O7Fl2QyDghEpXX
	 elraPDFkOFcI5i2zvXw15FuBbEvbc0ECGWcRS6grtDUIJJDWkGzplrpNH5SN6SvZho4xX
	 Nn3+6xF9PKwxnRmwwEpnlQOikg0tnT3kM5Lj60H7IEodokMxRDwtaLGNuk94QPyYM8GPi
	 jGEVRpoY5EfpF2YJiK3pJQgZe/Ar/wRGkB4ufwUQfykZDTe9pR+H6MEjb/0v6PwJpZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="N/O+eIz5";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662549;
	bh=yy/Sz6wUkuOcL256s3ZmLQMSf4zn9rfM7jfrHfkj0PM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Gry72/AXd2tyT1Gh1QOwrYhrIWrtjIa/2oBZH9mxK4QDIlqVqRT5/Fk1FcJHnxCfn
	 HA1a4DLlICjHHeXoMqz30bOj5rWcCin4Se9zgLD+DJcBItg2KzFxfWvq2vzhteeDFp
	 NgQloJuRH5w0ZfaJuYux8EnEc/hPA7q/MUrKHtGtYgRoAmKfWSpZ674QWG4al0sKuV
	 u5Gc9PUk58+TEJhqiyYDonejMHnGR27SKzgdOQy+gtZph0G9NeBJ77ybtz/saox01Y
	 /tB/sgapiztK5QD/kjfhulBDhWDk7Rq2yLr+W1tcNLx/Oo8oinG51kjw7NWsg/xb7U
	 bIP+9LiiSi87g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DC3A408A5;
	Mon,  7 Dec 2026 16:55:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E0F8A372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DDE5040881
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbEH-WSLYT0m for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46566407C4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=N/O+eIz5
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 46566407C4
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:42 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so301005e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662540; x=1797267340;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yy/Sz6wUkuOcL256s3ZmLQMSf4zn9rfM7jfrHfkj0PM=;
 b=N/O+eIz5f+6G8BjeZPrCTEFM2jrD4Iyf/5yhMV9NvNK9om0gEWDqBFdVBqxjJltQ+R
 evVWC8S+n/5b1Le+aEfIM16SnVSLBWzXQhAx6vUDCbeC5o7sCT5UAW3HhflvqeQKF+63
 waubN84szWZFa2JJskWdT9NmWQIBgJgLsEMG8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662540; x=1797267340;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yy/Sz6wUkuOcL256s3ZmLQMSf4zn9rfM7jfrHfkj0PM=;
 b=osrJrJzoOx0mkQzoi5N7OX4eUd7xlywb9zjdLO/TW/KCIl5ruAqxIm3DciKr3XPwcC
 AOr1Ceay41L5Jey3xPFPnVRID9G6WKzM1x5ILkNzYub8GMuyObfwg2vq+wW3w3Pg4BG4
 e70C4MUEfWDq92DCQVuPc0+iHm9Eq2EvuSQPkxglLiib3qL2+6Kr+6zxoHV/BpLvIXUz
 9EaMirAbicOMCKQHOj7Z29aZvXUw93sUR13SuG62FZ09QzXA1L7E8XTjMya3acFnzpWL
 QGWjsIvjIyPi7jKRW2VK9TbuqQKK4Qm7oApoZ/T6BrAXTXYhkKpdDp0etuWmlUYOYerf
 JYEQ==
X-Gm-Message-State: APuU4Z/usY1zotzOFuzX8rfPCWpGl34ih7b3o0E0qWqTKSQAqyVO4ht4
 MG5I18lJi5OFauF2OaK/j0uljfsfcyy3I4Zdtj5ZVdzrD6/dExD6Y6lU62RPz1ZfeBx6JK2RlaM
 n8gNy
X-Gm-Gg: AZFdTZeZnikJXFnUhb+7wrpbfaQNx7dgRyLW5cUEMqIqEXoIPqKp8+HJXZm8FGKDR/V
 GOKVDhj3VoPm8aFmvxBwCFGLrytOdC0/oto4vKIW2rNLCTbCX3Zwi6s9x1Ik3w2UdwaOaVgCzv6
 jHntFVoaNQcLeiZcsys4zF3w7+Bv0FenwSD0xNqjrG7jXPSsQ8Vu7nb++vgXm67s3xagSxdu5AL
 LMsNtB3G6U+kmEp+b4Jzz2pYT+9JL2khEyM0yTBvUwbZd6hTgP3k/QowrmAKPnl1oQfbRF0EEID
 hj3oP5W50XBdpEtvpy79E7QUrH0Q+Ln1vcdJryzWvuuXTylbc5W3tp3/SwF01H3LCKx80ZWjkCM
 T1xNqUPWhhuFNlaiK2frM3zY+dB+FVxTmuKs0xd9Y46CxN/2/ua0dR0uYoqXSP5xllxruQOmAP+
 nkiTP7sjkHSlzjaNvemNSYiISqyEuUnKfbK28N+/cuouyqRS6pZ3mzYMD1TjbHwzal6qhPvfXZA
 NvIkSthVGQm4Ybgk/9NUwscg5PU/bUCSxi0zC03p2ChklaNWHGP+qNfCEOXxGAMzRA8RUGO0wyJ
 YxxXOKa+eHqvdn9AGCxEzFCIyi7r7BJ+Lyjt59LRHUIqW03VhI3LmhCZqWI4DJJ0x7N3SJSZLJM
 VhYOt6YGijy32+A5za76Nh7ElYMEVFw4XGP1oEzoTPdLo7LfJ5iboFbeoKfTdnumF2Q+omKMQZ2
 ZHahZy2eH1ybrOYR9Sv/QeUOsY6Q==
X-Received: by 2002:a05:600c:45c3:b0:4bb:ab2c:67f7 with SMTP id
 5b1f17b1804b1-4bc06baf8c8mr1921735e9.8.1796662540366; 
 Mon, 07 Dec 2026 08:55:40 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aa8ea5sm3017505e9.0.2026.12.07.08.55.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 0/4] imx8mn_bsh_smm_s2/pro: enable the display
Date: Mon,  7 Dec 2026 17:55:29 +0100
Message-ID: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables the display of the BSH SMM S2 and S2 PRO boards.
U-Boot shows the BSH logo as splash screen and hands the frame buffer
over to the kernel as a simple-framebuffer.

This is v4 of "Support display on the BSH SMM S2/PRO boards" [1],
now split per subsystem as requested by Fabio Estevam [2]. This
series depends on all the others. A branch with all of them applied
is available at [3].

Tested on the BSH SMM S2 PRO.

[1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com
[2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com
[3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4

Changes in v4:
- Drop the unused bits-per-color property
- Rename the display node to display0
- Add commit message
- Split from the "Support display on the BSH SMM S2/PRO boards" series

Changes in v3:
- Set the video PLL rate to the pixel clock of the panel

Changes in v2:
- Drop the dsi-host node
- Add commit message
- Drop the custom boot-on properties added to the Linux device tree
- Drop the #if guard around smm_s2_setup_simplefb()
- Fix the style of a comment

Dario Binacchi (3):
  imx8mn_bsh_smm_s2/pro: support simple frame-buffer
  imx8mn_bsh_smm_s2/pro: enable simple frame-buffer
  imx8mn_bsh_smm_s2/pro: add splash screen with BSH logo

Michael Trimarchi (1):
  imx8mn_bsh_smm_s2/pro: Enable display on reference design

 .../dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi  |  17 +++++
 board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c       |  72 ++++++++++++++++++
 configs/imx8mn_bsh_smm_s2_defconfig           |  21 +++++
 configs/imx8mn_bsh_smm_s2pro_defconfig        |  21 +++++
 include/configs/imx8mn_bsh_smm_s2.h           |   1 +
 include/configs/imx8mn_bsh_smm_s2_common.h    |   4 +
 include/configs/imx8mn_bsh_smm_s2pro.h        |   1 +
 tools/logos/bsh.bmp                           | Bin 0 -> 10644 bytes
 8 files changed, 137 insertions(+)
 create mode 100644 tools/logos/bsh.bmp

---
base-commit: dbcfa613b40a26b62f6df780d7af440cd6f8d084
branch: imx8mn-bsh-smm-s2-display-v4

-- 
2.43.0

