Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289DB606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 12:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0ttwcwJm;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=laRxuDPS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EBFF6064C;
	Sun, 29 Nov 2026 12:20:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3pemHEd_fYI5; Sun, 29 Nov 2026 12:20:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA6A360609
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795954824;
	b=sYeoWMqUdJ8uljVKsIWq9qYVE4vfjCUZ4nyoIrLq2KlATPZT6Xfj9tTcdlMcELuix/wL
	 iI2jswI8G429UKQquo2IDsU2xr55GJ02+qu7W7OS4hrsKFVSdJ5jvInyjpGdDfpl1Wroh
	 u4TiMZQCkO9sVtubhRV4Y5GrTNRUVeQkkNIhUgYcvUTFKqZ1YbImbDX0IQ78NSnDwXro5
	 OtH/wYsmmSunfDPIlei+yNCWFHL6neFYW8fuaauveiuFt/v4cjPJmKOXSBEyopoGDzjGP
	 REq1HcCcmPMQHtaazrrpozDNv9McrMisQhJsFULNgUTZkiLgkpiA8Y0PuB/inSjS2FQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ohtUVB5dVP36q9d1K7+fADbHR3VzxdbOSykB2E9AKIc=;
	b=UDqwP1xjMKaH909DAu4ruDXs0PD1h5WsBPSMZg6GsFpIBbaAnNbVRga0A/gJlj/gNU00
	 WjFOpjrMGqq6Ja7yDhAvxZDFeEYC5oz6nAj0+rt4YDX6MFCSn6mgRnYpjSS1e2FVo7RPY
	 +nRyU4aK39A3lV5zXM1WBOmUJ7xi+NRdl1uqQUk/yWvIJXMU8vP9ZvlV+mknmksAUuKqJ
	 WdHw/4incoC3+pi9ph0VT/1brXMbuBW9X2qoGdXtu9LShkN4avZAuNCPQv2eZUxgTV6wg
	 3Y1XX9GFdiwwsb16+XJ2NlGFfXH77PoXHXa1J1LD9P2ArEkQRnxV4Jwaa4WWsKFP/pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=laRxuDPS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795954824;
	bh=ohtUVB5dVP36q9d1K7+fADbHR3VzxdbOSykB2E9AKIc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0ttwcwJmAsJakyXwLWjuhgfHGKn6hliQEe3+KhBs3RL70M0CWUIqBZUWQizIiGxhz
	 89bEgjvBVCtxgbVcEwXgtkMt/Fu7ohQsPFhEmSzoR0csR80MRhud/Xt56BnfpGWgCz
	 Jjvbif3bXiudyGjX2Rs0JMNYoW31C1nDWuhggjcB8AWM0fR87Ri4mmt/TsOFOg4GAd
	 Ffa2LeI+1KMOkDXYSiWaNRSDix+7WzJurAowN+cfyHC3CETcbfLj8ZugAeaFuLT8Jv
	 Y7YJ4ocd3pbIvId9cysTIYpTL8YsMuQK/g6VXh8q23w417Xvwn4CJuRoAdaxXHagB3
	 QJ+yJHzgwErrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA6A360609;
	Sun, 29 Nov 2026 12:20:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 390BF2BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2AE366060B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73w6Pw8s3NfR for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 12:20:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D3FDC60609
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=laRxuDPS
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D3FDC60609
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:21 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so5961891f8f.2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 04:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1795954820; x=1796559620;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ohtUVB5dVP36q9d1K7+fADbHR3VzxdbOSykB2E9AKIc=;
 b=laRxuDPSODnZOkxMs7wD8Nor8mzqQgDy78DkEWAZnJXrHuEKqAS2mGsA8IjCZjJSAb
 ejnvfsgHw3aYa82kIhERO3zi4/YD+8EoPHZvSHBDrlKEy7h0TRxBeH/GHf61hoJGnLEp
 L6oAFs4+jBVFQdGEWyzxQCwRTrj+2rWT+Dvf8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795954820; x=1796559620;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ohtUVB5dVP36q9d1K7+fADbHR3VzxdbOSykB2E9AKIc=;
 b=ZXG8M9Nppz3OXBkiB40s+EaECfarcoJXvkEGjGat871W6mHsaC6QYcTXm+bhu1GEb9
 SZIVNiNqImQGgowonOqx1kj8/6WZh/IfQUdX233Anp0u1aLd9MewlTpe/8VEm8bBG7Uj
 jbABeZ1oiMJIvY7yqQDUVQyTtYaZnU5xSzhdSC0kdbLhoLQNGDupAn79RaZRGaML5bej
 0+eoUwtLy4xpsBmHlgX8Ll6mnN6Cr1BYGJLK+SKAZMiu4tOrvQMSjmb1hdZiZqu45j6R
 ud9JjxbBjS+HrH4maXbB91oHCfPp0zIg9kKJ0VecLeC+0DwhU/73NDKLQMCDXhfMzn8E
 f9zw==
X-Forwarded-Encrypted: i=1;
 AL+hErGTm/CMlwxxO9hCdtqH9tJoOIu9yMMJ1HeWdyU+EDEGaNwdHQuSWAYpaUode+fvfeGFggVd8WE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8KquIeMdYDQJXkFRBpbLYKwULrvpkDG3dl+y8a79oV4unzHR02
 jlTyKsV+VgezD5ZzJzp9aey52PYQirjHRP4yvagQ8RJPQ++iR8TMDGFlQrn9pcfCaOw=
X-Gm-Gg: AZFdTZeiY4ZSekQb6ygS832uoZVpOuSM+MYGxs5vSMNTDgQfUz2heVgu0K/vLDXGcyP
 T28M5Gdm5GECAEI9us7FNPtc/0tclW6wPrJ3t97kSnG2C4fK11uDG0k7v950DO7C6HrkgMZ2451
 /+taLSS7raT/2jyyS+0bdpFrdXHjvxA9E66VbmwdQNQwXgZXsPhN4HwPkSEHz7Sls+9j1zK46Jv
 HFXyqlcqc2hM78T2C9YzS9UvIOt6XTtclgsZVvVCCYb5t7ZiT5ApL88olq+JnWtA0oIrgxdY4Rq
 afdNgnReDq1Ix8Kx8O0Q42WI3e+CKv2pJn+1RpuJggXsMSAsk0G5mmKrCgUVrwYvrcUVccbd1eh
 U7WZHMQctDbDSv2OF7Q7HTZBYw5MJmKgn8g5SpNq7VRJcQKsZwYS1boKYd1fFW7fL2TeHdXJCWc
 IFAzcWqqJy3JauwF4ZKGzfYiD9Nm8k4krk1rA9vr1hN8OPfZwam3FAIjJoMzEMYzzxCG+iotngS
 ILoROjtS5K50W/eJly5200BLnCEwOQsut2uNzwhBm8UdJP2hmbkbD1SasTrdUX9hhoQ6pwaiCXQ
 5alFbx/Qq3YpHMWSbIIm8cPHBap0VZLGXo7s8+KUbJ+XRQSecwl2id63bRBGz8u3kZzfioeP1T7
 bz6jYIOibbbh4gIEvsuj69AAyRwFoDyIvZKfna2mVgZzJwAEk7GMUabCzn8ZjF3LNHRQ+n3Da6+
 4q1RsAEvS13Li4SdwWcKrMUqtVLQ==
X-Received: by 2002:a05:6000:2dc5:b0:4a8:1b63:2165 with SMTP id
 ffacd0b85a97d-4abaab631b4mr61732923f8f.8.1795954819297; 
 Sun, 29 Nov 2026 04:20:19 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe48sm53213586f8f.23.2026.11.29.04.20.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 04:20:18 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Fabio Estevam <festevam@gmail.com>,
	Stefano Babic <sbabic@nabladev.com>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Annachiara Gallo <annachiara.gallo@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Manoj Sai <abbaraju.manojsai@amarulasolutions.com>,
 Matteo Lisi <matteo.lisi@engicam.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH next 0/4] Add Engicam i.Core MX8M Plus FE C.TOUCH 2.0 board
 support
Date: Sun, 29 Nov 2026 13:19:37 +0100
Message-ID: <20261129122015.2496161-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Engicam i.Core MX8M Plus Fast Ethernet
C.TOUCH 2.0 board, based on the i.Core MX8M Plus Fast Ethernet SoM with
1GB of LPDDR4.

The first two patches extend the i.Core MX8M Plus code with the 1GB
LPDDR4 configuration and the boot from the boot device. The third one
imports the board devicetree, accepted in the i.MX tree for Linux [1]
but not in dts/upstream yet. It can be dropped, moving the board to
OF_UPSTREAM, once dts/upstream is synced with a Linux version that
includes it. The last patch adds the board.

Tested on the board, booting from both the SD card and the eMMC.

[1] https://lore.kernel.org/all/179547204936.3036195.15781860181086275991.b4-ty@b4/


Dario Binacchi (3):
  board: engicam: imx8mp: boot from the boot device first
  arm64: dts: imx8mp: add Engicam i.Core MX8M Plus FE C.TOUCH 2.0 DTS
  board: engicam: imx8mp: support i.Core MX8M Plus FE C.TOUCH 2.0 board

Michael Trimarchi (1):
  board: engicam: imx8mp: add 1GB LPDDR4 memory configuration

 arch/arm/dts/imx8mp-icore-mx8mp-ctouch2.dtsi  |  166 ++
 .../imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi |  125 ++
 .../arm/dts/imx8mp-icore-mx8mp-fe-ctouch2.dts |   17 +
 arch/arm/dts/imx8mp-icore-mx8mp-fe.dtsi       |   62 +
 arch/arm/dts/imx8mp-icore-mx8mp.dtsi          |  199 ++
 board/engicam/imx8mp/Kconfig                  |   19 +
 board/engicam/imx8mp/MAINTAINERS              |    8 +
 board/engicam/imx8mp/Makefile                 |    3 +-
 board/engicam/imx8mp/icore_mx8mp.c            |   25 +
 board/engicam/imx8mp/lpddr4_1gb_timing.c      | 1850 +++++++++++++++++
 .../imx8mp-icore-mx8mp-fe-ctouch2_defconfig   |  106 +
 include/configs/imx8mp_icore_mx8mp.h          |    7 +-
 12 files changed, 2584 insertions(+), 3 deletions(-)
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-ctouch2.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2.dts
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp.dtsi
 create mode 100644 board/engicam/imx8mp/lpddr4_1gb_timing.c
 create mode 100644 configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig

---
base-commit: 8e939402ab242b02e50cea8b98c51cb4c51546fc
branch: engicam-imx8mp-icore-fe-ctouch2-upstream

-- 
2.43.0

