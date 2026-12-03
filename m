Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2AF606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=whQYFC2N;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mOH0AAqD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2E2F40AD5;
	Thu,  3 Dec 2026 23:55:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZU1hZNLLdkQs; Thu,  3 Dec 2026 23:55:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45919405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342106;
	b=O9g957eDrFXh7afuKDykSFLO7RLPBzrzIwsUrN/7WceW5n84/my3jd15RJEW+hv9F/Dt
	 lc0rTgeFfoncmOYypOrGxebeX11APjJL44NUEw2tAke+oxxgNuktn2DvPjaSHYj8a2kol
	 OYLrTEpRgHoMzSc+jZCcQJmObVK6bM/cq02OIYMMU4llPfRpBn+ZjPgkJ1Buv0n9vBX0L
	 6q0VbOwwiBnnaZBBh9eKV+aKvOauGM+FsU1M8dZWoyvJSdPJlei0vbveKhzvmI2cAgD/I
	 AVRmzduZhUAJmy+/x2VyZG45dGA3BOe/M6yPqRfsjN/rP0GWOy271+xXCeCaUlSrS5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YdkagNlcHMPGgp3Twe1tuU9U5g1OsK/H8HqdhIWpvVE=;
	b=CR4P72vRFlvFouqzwK1TSdoXu8tq8ytyKM+AYsGP5g/B8cf1cG49j4WPNK9IkrigFU2Y
	 3pM0u3IkED2OmNL1fVB8Px61yYJtyL/oSjQgdhVSMhYPZrmh6UaKEJyqY0uSuFpT01A2O
	 2Zwj8UC/yVkw0ldAysuyDeS1ueGPddKyn8by1EqxWWS+gvARLlefSiczL295Vg3mIEMCp
	 EVqZgODRijKYx+1vFxlVHlsubZ3iKFMzdLw/VK0uE50vJm/xltYzIhRbKblotRKs56niI
	 7KbXeju4VoJEuNnUPb5sCMLmtsk82cajturzf6xH+u7fIClu2FNOafwr7cciWeXumdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mOH0AAqD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342106;
	bh=YdkagNlcHMPGgp3Twe1tuU9U5g1OsK/H8HqdhIWpvVE=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=whQYFC2N0B76c/+e2B5he/EAWL2zLgxAA/hcmU2xkzceiTzYPYRtaFEm3CRmLdbrN
	 YFvBB1i+/nPBkw2Kf7bT4XoYCmg6y42XkLuPWPbYKBT8q8G4MFh23ELStjUudLEMaI
	 gmt/2KLl4RnvzxMNXbE3t1bgyYhO7g/RURqvpNf0YGIAdmBCgrydmheKwcQAFI0Xx8
	 FqUZDzS7w5AY+jbnyw7cP5mUuN87SXKwS+n6mzvCFDvC6w1zX88A3oSvMeJ3zab3hC
	 mS/4sLxctcvtP4GusN4hz9biVy89XijAViE/R3TpZKOb2se2w1NPoEJTcrSBOkqCG2
	 ZfQrMS9zw2bBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45919405FB;
	Thu,  3 Dec 2026 23:55:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED867E0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D3F47405B3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GTuBE5oNejxf for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 836E2405FB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=mOH0AAqD
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 836E2405FB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:00 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-843b6f8e2c7so589341a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796342099; x=1796946899;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YdkagNlcHMPGgp3Twe1tuU9U5g1OsK/H8HqdhIWpvVE=;
 b=mOH0AAqD41MBWdfRfT8no8hg/XZYEsgZsHY0MJ9nAKFrrybl6LjB8YHmNXU+FEIc6M
 pTMSZweQU6S0FkjxTmBDnuhVqasX3h0aHLPbC+HhV4f8HJq+N+n7RSFp2qGJcjWiPLLo
 ccPaTUAKeh/3B4D2s4Dr4N15RBKSAb/kh49xAcLyd9TevSWS0kKkkbNHWQYRXPp1TLAX
 ztGaxEG0ClEQu1E3RtbgHDG1+c74N2Mj1ekThSpa4DsowfgA59oXUcjIIEd8ME6ngTU+
 j+wVH1etVCTAnssmrwUYZKcRqEtazCx8QNRdT7KzQGwRgfdSRY96/d9HKm5wUfOUdVlY
 d4hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342099; x=1796946899;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YdkagNlcHMPGgp3Twe1tuU9U5g1OsK/H8HqdhIWpvVE=;
 b=Y0BQZBV5+RXiV9GsCr/UE2Nh4hkPqoZmFrNo//H8E59GqrAV0btxv5bvFO6mDQjUg2
 Dft0JKnZfgNLT8rwWz+oaXNZdNDXiXc2PzGS+tZ70li7F0XYLXgtDlU2f00VTPKzH8Tk
 Ki3NRpE6DnF+B73CIYqXQBGFXoAQz8ihNC1Fo53fMrkU4V0OfWuEx0s+Zfp0qpRG82TH
 zXM0TFwn2ZBqo8u5+HE24CIRHl8G8a0/5a2bmQp72QKVFrV6sHeHx5+5/b9QNsedYfJh
 CLO+4BNkKSCNqwtXMP5AseEaRNxheNAO9iFzvcib5fcHAXhVE50U3P65fOfwUNIo1rx1
 ClWQ==
X-Gm-Message-State: APuU4Z9JljKSsIIQQs6VM10hC6ZlZj+AG+1n4+JhksA7Tt58ueUc2Ye7
 0O1VB3LQnVLU0Hp1UsorTTC27NJD1IV83WnA1M3wl5ECoUJd/WFds65E142vD0Y64h4=
X-Gm-Gg: AZFdTZeS+SnLKnghROGySWNeUah2rNO7I//K1DJGdq6qYIxKsEA5+eJ2pnXSatFOaTc
 fTxLqAlbkg8lvquCSJH45AlArX8cOvsZ3/0URO2STQ8dJEQZTZUnV0O/LEpRsA6nD0i0zRBITd7
 QuDA1ZDVb9uQacw6LILYm4Iw9z2L7nge9CfFg0WRBrLz1JSf0DBPCjNUkHEnKvPkkgvtz2/qA4x
 HpM5TcIorcgesDJYeKqHmPZBvykQ/bYDz0YU0MxeFYThV/A7QD7Yqn1Z6Jv6bbgLliY7C34IgGg
 4UdYdr0BkElIb6Z4E6xuGzQiQHHx2kr+ZtliuFKrPnxABD3W85fI5hgybFNQqqqqw0QjSijYjCY
 AYUimhctLbnRP3iciRhqXD++e9IoQhT3wdyeXZ1T+wHaiP8za2lLbUzD2k2sixG6gt6GfRZPVEI
 v+jK54kX6cowt5+jVjQctGtDwGtpeA+W5jiVG3qCeFZI6bWhtOV+cRHs5CJeWHik9yxXGn8cUwK
 ljJYvIzuJ6IpcM+67j/gmIcv1O/zLvVtVMhZKQH79Ntts9uoUJbgzKj3S7NhZ5/Y4ghAecEento
 3pcYbcVyE6L2p3cLyxXxMv9kZVUbHxFXsQ==
X-Received: by 2002:a05:6830:4c07:b0:861:5a01:b30a with SMTP id
 46e09a7af769-863f89e236fmr399277a34.27.1796342099074; 
 Thu, 03 Dec 2026 15:54:59 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81fbe50sm467104a34.12.2026.12.03.15.54.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:54:57 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Subject: [PATCH 0/5] arm: mediatek: add a Genio 520/720 download agent
Date: Thu, 03 Dec 2026 17:54:23 -0600
Message-Id: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oy27DIBBFf8Vi3ZFgiCH4V6Is8DC4tA244FiVo
 vx7nYfULLoZ6Ur33DMX0bgmbmLoLqLymloqeQvqrRP07vPEkMKWBUo0SikLp+UTJs6pgEUJbf6
 C4GEkjdoYiaOLYkPnyjH93GcPx0du5/GDabltPRuVv8+bb3nU/nRDd5dJpf+R5VLBkbHBIGtt7
 LAq8frrE1Zq/wKXzBA4UskxTTBzhVYI9kQhoh0tejWseJsZfWOgcjqlZeh6h1FL52w0FNDtyMu
 dd2yilGY7tje9I+mVOF6vv69iyRZIAQAA
X-Change-ID: 20261117-mtk-genio-720-spl-da-bc3236602b9f
To: Macpaul Lin <macpaul.lin@mediatek.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=12589;
 i=dlechner@baylibre.com; h=from:subject:message-id;
 bh=Boj7e331mP6XuGldTurJ58RsQaEZuAhV703F+ghAhMA=;
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEgE15zLnEarlgrzKxCpt5hT1dDB68U3kcAac5
 Bim6crKHYqJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxIBNRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AT3wH/RpmvXpXlrEl08fVuJgpMEiYblwuoXnuk6kxX44
 xJetWEvvqGuW1OAZ7KQSlQwshHn7z5tiP2u0jp9ZmU7Ml+nPm83igd+AAuiiUXbIDTXlGEJqNYF
 CayaFrv+q9/J4X59ZpLL2430WTEmMFlW996CBOJVCQqqV5w6bI2/j/4uGmbv5Lvc5j7dOAGdHJW
 rn6MtsfkrwIOsDqxae0mbQL2I2ymXwxfwsmy2ivwo3iZBFgI/XIJuMbGerajweyiO1V1jmeD6ib
 YB+Rr+r+zTNXmYIGtVyzIHNdeUdZGdAv9HaY2B5Q60DDRzKYRld82fyMp6rKP6wqk82VmtXuARO
 Zd0E=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a BootROM download agent for the Genio 520 and 720
EVKs, so that genio-flash can provision their eMMC with U-Boot instead
of a vendor-provided agent. The agent runs USB fastboot in SPL, like the
existing Genio 510 and 700 SPL download agent, which is the only variant
that fits the BootROM USB download limit together with the DDR loader.

The first USB port is described as an MTU3 dual-role controller so that
SPL can run it in device mode. The mediatek,mt8189-mtu3 compatible
follows the Linux binding patch "dt-bindings: usb: mtu3: Add support for
MT8189 SoC", which is not merged yet. The node follows the MT8188
layout.

The DDR loader must be built for download agent use: it must not access
the storage, which may be blank, and must describe the DRAM in a
transfer list as for a normal boot.

UFS and SPI NOR storage are not supported yet.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
David Lechner (5):
      arm: dts: mediatek: mt8189: describe USB0 as a dual-role controller
      arm: mediatek: allow the SPL download agent on MT8189
      arm: dts: mediatek: genio-520/720: run USB0 as a device in the download agent
      board: mediatek: add a Genio 520/720 download agent config fragment
      doc: board: mediatek: describe the Genio 520/720 download agent

 arch/arm/dts/mt8189.dtsi                     | 29 +++++++++++++++++------
 arch/arm/dts/mt8371-genio-common-u-boot.dtsi |  6 +++++
 arch/arm/dts/mt8371-genio-common.dtsi        | 16 ++++++++++++-
 arch/arm/dts/mt8371-genio-da-u-boot.dtsi     | 34 +++++++++++++++++++++++++++
 arch/arm/mach-mediatek/Kconfig               |  5 ++--
 board/mediatek/MAINTAINERS                   |  1 +
 board/mediatek/mt8189-genio-da-spl.config    | 28 ++++++++++++++++++++++
 configs/mt8189.config                        |  1 +
 doc/board/mediatek/mt8189-genio-evk.rst      | 35 ++++++++++++++++++++++++++++
 9 files changed, 145 insertions(+), 10 deletions(-)
---
base-commit: 592f30997f6cd294ca04a9e6f0066f075659c0a1
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
change-id: 20261117-mtk-genio-720-spl-da-bc3236602b9f
prerequisite-change-id: 20261013-mtk-genio-720-spl-nor-9c67d62e3367:v1
prerequisite-patch-id: 6d06730fdf0b704dfff32c9a64d51f19cc118e2a
prerequisite-patch-id: ccdb869e04eff620964fb28d179f91a0fb275cb1
prerequisite-patch-id: 1ef319e6a957cd1375164ad8a85b59755aff92cd
prerequisite-change-id: 20261118-mtk-genio-one-defconfig-per-soc-8ccdf27b72a1:v2
prerequisite-patch-id: 79df99b8a797eed3bedbfcbafb7cda7e019f0445
prerequisite-patch-id: bc8ebcd6928771bcb436408a6c10ac4f00b2c265
prerequisite-patch-id: 0f5ccd0db365686315ced7255063d0404cdf5250
prerequisite-patch-id: a435fbd4cca84219d404138e2d8ee1a96d669366
prerequisite-patch-id: 4407c23f51001d4996a8e790270825fd8281d7f5
prerequisite-patch-id: 14bb13c537f635ee2589d626e0031e9a80c348d5
prerequisite-patch-id: 0b59a9f24e103a77700ca1cc99052ba318017b9d
prerequisite-patch-id: fc1dc7d141126db709479fb8477fe11536e6811c
prerequisite-patch-id: 2b22eb0b87c0c9e5c35e0b2719eedb3228503dbf
prerequisite-patch-id: 90108657775725ee881493b1af8e2ae51c8debc9
prerequisite-patch-id: ba3b4599b6ce497f7bf5bcafd2c93c89a0c7f5d4
prerequisite-patch-id: b47cebc4433bc3a0e5c3932a8cd64afea88d32a9
prerequisite-patch-id: a8a6f8e478b4888ff1c6affbcf14f1bb801f6cb9
prerequisite-patch-id: 537ec57f093f5cc68529116aabb6fec1296e9ed5
prerequisite-patch-id: bcd4644665e032714d68c49ad9afb36b25b9f418
prerequisite-patch-id: 1eda3254e8ba4f67886c788467d5cb3e706e51f7
prerequisite-patch-id: 0396e7309b235e7a577aa54549f260d6561d6cc5
prerequisite-patch-id: 3ff8b871bc763b373ac93eb095a0ac362f4fb4f9
prerequisite-patch-id: f3288ee3e395bff11655165a34c9617be55cc52a
prerequisite-patch-id: 893c19a121729050c2095888af67d5cee32c67d1
prerequisite-patch-id: 8c900b341eac7dd1b2f69a434b2fa808ac79e914
prerequisite-patch-id: 2fc01bfc8eec91fc2d5605f0705a2684f95a6348
prerequisite-patch-id: c477c1c8ce60c123fbdbaeb7e03e667dfab3c4e9
prerequisite-patch-id: 8a5948a8c6bb3bbee6027b6dcfbfd541baf974b1
prerequisite-patch-id: 3bf054b236a854fb0c943b7c145307d788ec75a7
prerequisite-patch-id: 4bc50579c3ef1764d20c45634bb7657275c1bb7e
prerequisite-patch-id: cff2744e0092b00c0fbaa8ee947946c603763828
prerequisite-patch-id: 40ed7ccfe16c66c24fd8799e8d98db331ad4d6db
prerequisite-patch-id: 07993f0faacfb9a9c5201aa17b3dec532ef44abb
prerequisite-patch-id: 4b4df5682faf0302eb47c186797efa4bfb18ae22
prerequisite-patch-id: 189003b7f6ad56c845fcba419f81ebd97f660f71
prerequisite-patch-id: e1c8fc2325a6cb31602affe132d6c3e747289a8e
prerequisite-patch-id: 0f5ae27e455ca7dbe3c7e8f80555a46713c5bef0
prerequisite-patch-id: e4922af1adcec8253060e028bade0ea7f34b3188
prerequisite-patch-id: d318c51e0146545d6ecd1029b8072f13acc086b1
prerequisite-patch-id: fbf288d3729c68e2279df377fd81aeaffa1c743c
prerequisite-patch-id: e9571de73a26eae2bf385bf02cb135d371e676b6
prerequisite-patch-id: fabed078f3037cdb10a27a45cf76751f51d0ad6d
prerequisite-patch-id: 89de525476369ee7aecbe9ba449e2a3dcde04b75
prerequisite-patch-id: d2841ddf9edbe67e0833aa776ea8f90e598ab61d
prerequisite-patch-id: 711d9221cc9d830ad49152c66a7147431eaafc72
prerequisite-patch-id: de97abb3b912dd3cbe30c8a61c947c413a335f6d
prerequisite-patch-id: 63b71d6eaeb809e20cd483d5c3e5c5687721246d
prerequisite-patch-id: 8b52eaefa2ba559745cc0c4163d70076323f7cb9
prerequisite-patch-id: 29e47bf627a5920b02b5add9c43a3c674baa73c6
prerequisite-patch-id: bb072b2e83b8f14e03612e1178d9ed66304748b9
prerequisite-patch-id: 2d227a4e5abb3571450fdd264de46d33c000af52
prerequisite-patch-id: 9fcb184736b354808c6a7275a19085ab18afa07b
prerequisite-patch-id: f3540c89859faab8738b256d5c9b52356bc569f0
prerequisite-patch-id: a54e83625c5f6c651feac88fdfecf3cefe244d19
prerequisite-patch-id: d736976c3881ef106bf2d5c17f3038cae339c8b7
prerequisite-patch-id: ceaea56c206f8b0de735e1bf27cfb3f0ad4d4432
prerequisite-patch-id: 3dafee09c88e4621ee1282961aaca40f9dfc891e
prerequisite-patch-id: 2aa06c6d07b125147e3a6bcdc620e19f9c5885df
prerequisite-patch-id: eb93f71f16b3641ae6a369b1b3113656656f65e3
prerequisite-patch-id: 575d26f405980ef8a1be726c9ca0df679eb77d84
prerequisite-patch-id: 6b9e9c6e1f9cbc0ef3b716cd8615430680354877
prerequisite-patch-id: d26d96ae77f18c9f30cf34a7a2aee5785cbeab88
prerequisite-patch-id: 8bcee579478cae6e93ac80d6537539b01383526e
prerequisite-patch-id: 9cea9b8ce992e8666cdc8c07ca5ccb5e2c4c7309
prerequisite-patch-id: 3611230f574cf0a7c715c0a02d5e7f4983b2fe06
prerequisite-patch-id: 0440203c9c4821aa8ee80d3b5335f732279ac220
prerequisite-patch-id: b9b947b99b717efe93c26634513daec32b8d7146
prerequisite-patch-id: 4c170f37fd9414045fadc260de87d0003be5830f
prerequisite-patch-id: 79becccd91b71e352741d4667678ec9d274fa5ba
prerequisite-patch-id: 2485daddedf7a52d1f301a2838699e12146bae23
prerequisite-patch-id: 2deec05c2945ecc870167f27e13dd10093ce5dee
prerequisite-patch-id: 18f20d517d9b3e4edef097406b6147c18e9b515d
prerequisite-patch-id: f1c4a9e1e0a4b43e984377438204574bd6be8638
prerequisite-patch-id: b179a70f55014902815f50714b0d304757d17873
prerequisite-patch-id: 2f20b1960f176006a65df0db3a883e05678a2274
prerequisite-patch-id: 6c44e76abdeb8319ce17dab256fb99ea6a5e77ea
prerequisite-patch-id: e2797515d1f51c260b7f991889e91f7b7b44676c
prerequisite-patch-id: 02f4420a0bd9ac7d1de7eb1a3ad59ee2fc117804
prerequisite-patch-id: b7d35b10e31938b57bb38aff7145eae090893f2b
prerequisite-patch-id: ef70f6dcf4e6aea68256028734614efc067c954d
prerequisite-patch-id: 7b0018d240640afe5884016e6fface46efcbc8b4
prerequisite-patch-id: 569f315372b1b8f55a5a94f1385175252dc33b9f
prerequisite-patch-id: 626521a0082e6a51722120a189d64c3cfdff6750
prerequisite-patch-id: f5f6fabf8e9a55c44413a76791d3713fe6415a33
prerequisite-patch-id: f031399df28961dad8315ffa6ad1ee0ff77116ec
prerequisite-patch-id: 93483198419cccb47c2f31e79b5e31d3e9c99a7e
prerequisite-patch-id: 800ed16084da22bb470b878714b22960475acd3b
prerequisite-patch-id: 4a4b9cd2ca3c950989ba88f145fd93b1e9840b77
prerequisite-patch-id: 708420544f05adc9683983694d7eda5c671f00b1
prerequisite-patch-id: 93318a4ddebf24432063549989b91d9ff998bdec
prerequisite-patch-id: 55ead548e0a7c82c4296cc9b9fa047f110c1e306
prerequisite-patch-id: 34bbdb130ae694420b954f41a536b8eb8df77791
prerequisite-patch-id: 5a62f8304a1790b31accf47af84815bffaa92b89
prerequisite-patch-id: d2e87bf5a992d19bde372fb230f4589242f12d40
prerequisite-patch-id: 0429aaac18b3a3d564662f2b93aa3af755c880db
prerequisite-patch-id: a577a9e2266f5b16dd0bf1b8b4312952f736380d
prerequisite-patch-id: 3223b00fa7e9c330054e19f256b4e601008160f2
prerequisite-patch-id: f1cf16250799f803bde22d6dae704cc5338ec76c
prerequisite-patch-id: 781986f407c7f833f3a157bcaa9b6384f964fe11
prerequisite-patch-id: 02b38c80a29bacf911dff822f7a022285bfd6c8a
prerequisite-patch-id: 6044e9b4883574d1350c02107179c32532d12c7c
prerequisite-patch-id: da68d5daa20b63029f1de165d40d399fb0ec0207
prerequisite-patch-id: 0d9bf4d3f321845f908bc96dcf0b844c14701218
prerequisite-patch-id: 24910c0e34355ac74ac3e0701e24d09e18450b90
prerequisite-patch-id: 505d9b7610f1d9219851f0ff749c061be618e45b
prerequisite-patch-id: de19c1094bc466beef1d7d648974f925f7cbfb91
prerequisite-patch-id: d74b07172046dad0a639bb949a53f7890fabaa7e
prerequisite-patch-id: 958fa107cc651d162c33e2a867200c499f119eed
prerequisite-patch-id: 5c18df7c1a8a34ffc79b1d26adf7945a3ee452bf
prerequisite-patch-id: 33762234ab4e809a0e8e6b6b65c32718c8cf99f9
prerequisite-patch-id: daca212d2666231fe948b6603ff07107cae1f192
prerequisite-patch-id: 13da74cb022388cfec32e21ba03c9411f625faa2
prerequisite-patch-id: d431066ca661245ea5ea74fa9217d5c84b33a143
prerequisite-patch-id: c5e72d376397445bd4e2d5aa670b0dcb62a15a62
prerequisite-patch-id: f7461e3f15e562267802e0e9c0c1c573e8014406
prerequisite-patch-id: 51ed6ffa77b8e8eaf8cc6d3292bd9f4632ea39ca
prerequisite-patch-id: 1d5fbb162c8f6ffa8ae9055f0b22a6008a5bd8de
prerequisite-patch-id: eed84c9dced35c4e763777cf48fb123572b85f07
prerequisite-patch-id: 2dbd9c71fed90e03e446765fcf56fa19cc7c8b55
prerequisite-patch-id: 07c47c8f01b6912abab031030807a31c8d9071c6
prerequisite-patch-id: f7321ec882a79846135af7055c41684f6f28d157
prerequisite-patch-id: 73c1aff1673136645b5a1bb14bc142adb4651a17
prerequisite-patch-id: 68cac0d81f29340a9ede1cb9a6f14186819ab2b4
prerequisite-patch-id: 9394ddd46665d4b78ddfcf361118006d4ca15623
prerequisite-patch-id: 6d06730fdf0b704dfff32c9a64d51f19cc118e2a
prerequisite-patch-id: ccdb869e04eff620964fb28d179f91a0fb275cb1
prerequisite-patch-id: 8e5fb33155bcbbbdbb485af1c458876ef346b185
prerequisite-patch-id: b1c886e26349f8c76f360943f59a235682f60546
prerequisite-patch-id: 2962bfe1e28877ce3084a4ed224a923c98b9451e
prerequisite-patch-id: 7c4d36e6ffe65b6fa97f8b71bfb24a6a586f8ef0
prerequisite-patch-id: f90407b750be85bd4cbfde524266cd07a1cf7d69
prerequisite-patch-id: 2227ad82a5064ef05f7df93fe537afe3369e9c8d
prerequisite-patch-id: 05bc59a3d7d3122647e53fedc29d1a3b45f7b244
prerequisite-patch-id: 6284408dbe0e55d4bd399ce31a0d43f1d1072625
prerequisite-patch-id: d7bd02815531fa012487e78b3ab2ed5dccc8a3c3
prerequisite-patch-id: 63618fa762d0c17cc5aa622889f35f727abb399d
prerequisite-patch-id: bbf1da8c9ae4a6a5be9347408701141250304df3
prerequisite-patch-id: 933592e6f9a985b8ec9bdb92bf6236dc36a31077
prerequisite-patch-id: 6aadb3985fba1eb034a07b55b222ad941718a824
prerequisite-patch-id: 99cf3494a9549523ad5a306b310132adc71d3029
prerequisite-patch-id: 12c044b5efb16694ea9e2be0d5a608aa2a7849a8
prerequisite-patch-id: bbc0971c6b6b2cc984afee829d5595d33dcca341
prerequisite-patch-id: 5687ab3a2c31997dea671cc8a98dd6e491207a4a
prerequisite-patch-id: 09d35154d59fd0ddbcfa082a6c9c3d7e5fc7d16f
prerequisite-patch-id: f10280c1193748bb343d1b804fef9953c809044b
prerequisite-patch-id: 6f5dbd959b1f418a0a9c16c8fb485cecd0f913ac
prerequisite-patch-id: 4728e22ed4784988987368bce4dcd2dcbdeb4348
prerequisite-patch-id: 04dca62c35415e92449d5692bc0f735a0857d749
prerequisite-patch-id: e7f2e983c7ec5b57a0cf483899cba7e012bb8d99
prerequisite-patch-id: 187cc2a057f49f6fc1dedfa41f460001a2a28407
prerequisite-patch-id: 3bf3c90938956b7658c93fb0a14a21c7aa73631d
prerequisite-patch-id: c657cc664be7140cc4934a69a098a5e8bd980122
prerequisite-patch-id: a286cfc3d55fe09df57f36ced5d57d9f69af506a
prerequisite-patch-id: c38360dfc1c3df63a58394ae77f45b66b89b1198
prerequisite-patch-id: 05e583ebe7a544730fb7b5011014305ca9f41f1c
prerequisite-patch-id: f4b90443531397ea0cb7a7391cd1dbcd3cfee8a1
prerequisite-patch-id: 22477c0a4beebd64b3294b102f5df3fd5e36bce6
prerequisite-patch-id: cf86a3889f63cbdf3e179fab5b7518385fb73f8e

Best regards,
--  
David Lechner <dlechner@baylibre.com>

