Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1488606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r2HlSig4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePs8Xa+I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9614181F79;
	Sat,  5 Dec 2026 15:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBB3ks0cQmdC; Sat,  5 Dec 2026 15:58:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 358C781F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486328;
	b=V1bZInwLJCGwE6s1eZxMDYm4VyDAkNnEpYJ+wUH1BnXsrNjSRNqCkq05f8jrxVsvxdyf
	 DlZBhZ8M/j5k02dGa2glJ4Jmuw8kUxT3frb4CL1oAbGeTi5RSrA/IV+zVn0TSx/sqkRpm
	 +KT5eiQGXBLW4G51XdLZ/LCnRUiBmER8uWdMUT9bv1O2+YYF/zasgWUKPUdPu8m9rltpz
	 v0PnM4roS13mXiz/N6hVFtIpqeNVgRmNlYa9Oflc7uzJwgWWevD2OX3HBO8Ip8gaEj8gO
	 hBFHtY53ErmfNl/yU2oUZ8A5KXMuvo0WXBW9xcaHiB+HldhwKOmJ78YT+SbdTKWfMzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486328;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J1LaJHpSl287MtIaPTyClGYLMoCQ5yYoPQLf0VoMCG4=;
	b=Yx1Xukq0OC+H3dK+HwDlBGOX2rO0hms6RP8IRABRIIEuMb1bVTs8LDo1vpzNePpiWfrP
	 wvE8lyiRFKNnTWWHIk5k5wYlYXQG8EKzqWrU5Rb7fT2mujiprp7PoPHCrUJyKd1Bd7uv1
	 NNs3CYJ5pJZkPnbczSBWHkezFvFmx0tGvDJdWI4ozJ6V/FPxfpu1uepOsXRFo/cQ+YH2i
	 EoT5zGtXxfnEokGOvDV6a65MWzgQvkz+CPyDJ41xERfUNFgvygVfI7zKmVbXBBzxFDVx9
	 BIEiYfbmJRG2ZwNrjgZHzTc1dn16IH/YtOx31Hyvn3qbl+/Q3nNmMDl02iD33E2YyaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePs8Xa+I;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486328;
	bh=J1LaJHpSl287MtIaPTyClGYLMoCQ5yYoPQLf0VoMCG4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r2HlSig4KnG4JjfYBA8NpkhVJsF9svcDjOMe79hm9q9nQX/kaTlUu3ulpKMdbu4mn
	 ADzA0QZ5OFf6qOX6Bx/YsJTlQt4+f+1DFtR9Ebq4l76ltxZODgA7hRDWb+fCfkDuqj
	 LgvDlVkDrtICG05wueMhScxjhl4jd1QwnTw54qebGY6V76yxfzSZYyLjkH0eGHcf3x
	 pYAAfsV2u1eVC9aZ4WtU13ZuFrSDAOVCjjfo3u758BCRxHkcRTQSr9XwLx9DyhGkYV
	 IBYQDkXuFNppfw2Q1C/3BCuHS2VOgsoxdpyvTZ6VTet42KHhpr9NU9f/xC46EVbS9w
	 FZSGVtmy+5HPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 358C781F7D;
	Sat,  5 Dec 2026 15:58:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 40B3D158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2698481EE7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vh-Q5Upmj_SG for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19BAA81EE1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ePs8Xa+I
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19BAA81EE1
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:43 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso14810375e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465741; x=1797070541;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J1LaJHpSl287MtIaPTyClGYLMoCQ5yYoPQLf0VoMCG4=;
 b=ePs8Xa+IWyoK3Knya8oQiGAAVYdNQziiYcuHKdl33CbtejIJLyTJoo5u1xa3YLPl2m
 WaPc/06JCnAjDWxZm3tji2YIMdtp33ZpYgpWkFWKQeZOKwNWZ1Lg6HL0ei1DQh9eGUwQ
 nl1qWcdyEjaMOL8VK9O7puVPwjk1YyDhw2vklJq2QN3RIUtnLrQgZPYZniY+rWs2Kip0
 e2Qm2XO5QZNz2/U2iuvJrdDKno7IX3RIrWEXpVWBZzOvIbNuHY1oG7uV38PvaH6F2kUh
 q1IpetBRn3CoMDG5OYpuLzSkQDQKqqkY38wCKGtxp+rIujgahGGOXv2Zngq5V4ObnmEe
 1dPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465741; x=1797070541;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J1LaJHpSl287MtIaPTyClGYLMoCQ5yYoPQLf0VoMCG4=;
 b=QCfwtns5+TqEp5TNS7/dq/VEpya9jMXYT73KnGP753tDIxLKMujekscOKDyf1O4kKa
 k7AGq5yTgKKcsChGOTPgUGL02pZFjKxk4o9ddZaxl72UBpzLclH5fU/YhOH9/yTyFUA2
 N93SxmyztcW+PsWFU2T81NkGDpZrMQE5Y6eReJlbgCMIluJBxebGEeC80domMnjcNh7Z
 B/2/dps0W4/MzZO+T499Nlh2oCOekC5a1eC+Tm+Fytn8GbrL4Bsagt42ZfuFqMFpqF4Q
 cyT6mNex5iY1b3wZ44rzIX/pKQKDjvXgM0pZQLblqMnvR1I48bBy7jbAaXOAlkCJa1G1
 XyIg==
X-Gm-Message-State: APuU4Z+CAK+LBzCY26+kUIWoLela0of5PxCs6Bx7NZPotg3OVBMT7h59
 CcoRbIOotD9DDg+m3rsVeY4GvEa9UU66ZAeuKOt26SDKy1OAI6n6dJns
X-Gm-Gg: AZFdTZfIsLUdvKH4UpwkD0rHcuIkuk6FDwRDTfmrpr/BSwq/hk2Pl6N67EDOUsrtu74
 PNiM9FwhTpQifLBGeiLb/tBo9fJ6il1ihSApLlmQ1wg4WXmgPEDavxYncMXHTnoxdWk0qUGamkO
 OOdxsiwFLp45sH0e6Fs9kqkcyXiW/DL5wK2jglW6cS7MUmcig00L85cn+EtmiKhA6YuUDB5jPqv
 abj5iwB9KnCIvujlLv5cyTxAtBsP0+bPfeCyn9uF9Sy1dmX6D2z86vSHOOwSx32odqtGbInLpjY
 FD9tE6bqLQwAI9Le4S8MhJDYEsFFsIpBSWeCUnIMV6SBaRP6u5SD3CfcUYrPfZykzsBphvcrIoV
 aEtP03qfZMm1IPV5p9mxsGkA5ez3sVAxWh4OTz7bfRBoyCWc21mKTENl3r9dsE8+ahyx66xrYCW
 7Io/YgNqmJgNOIgwfd0WDkJtTKEsF48pZW/HwuLaJ88UOm0/LJmhwLtuTo9/QS97bs/ncMOXivd
 u4XEkvTYX6P0QrIj37s+9rhva0Vp+3SIjUpBBRNHpdrK5FXZO8Yxk2MX2HA6DnG72pfyyn9wpVl
 7+wARt5ZVTjeqYAqmEn1bXXEN9E/T4MLqu7F6xzfYtDcf/JBzLmGUJcPxEE=
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id
 5b1f17b1804b1-4bbeb8be480mr89992275e9.20.1796465741192; 
 Sat, 05 Dec 2026 02:15:41 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:40 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:44 +0000
Subject: [PATCH 09/11] arm: dts: sun5i-r8-chip: Enable NAND controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-9-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=3910;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=0cprjONF4uBvudNb2OJ1uI7bRNxDS1e+8F7srx6/vtc=;
 b=YA47Nwfyy3z+zXKfcPq/3/K5fsrwSltjfKOA+GUu+X0kW2CMOWhb9ZsG60QjXRcctsn9LIp4F
 ia14RtdI99kB8XF0poGMiQNqOlIFCbYZlw+2ITIryhP2nbJ4lWuOMDK
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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

The NextThing Co. CHIP boots from its MLC NAND: an 8 GiB Hynix
H27UCG8T2ETR-BC, or a 4 GiB Toshiba TC58TEG5DCLTA00 on some units. The
upstream device tree that U-Boot takes from dts/upstream has no NAND
node, so the sunxi NAND driver never probes, and U-Boot can't read the
NAND at all.

Add a U-Boot-only sun5i-r8-chip-u-boot.dtsi that enables the &nfc
controller with chip select 0 and ready/busy line 0, using the
nand_pins, nand_cs0_pin and nand_rb0_pin groups from sun5i.dtsi. The
file includes sunxi-u-boot.dtsi: U-Boot only picks up the first
-u-boot.dtsi it finds for a board, and the sunxi one carries the
binman description that produces u-boot-sunxi-with-spl.bin. List
it in board/sunxi/MAINTAINERS, next to CHIP_defconfig.

Use "nand-ecc-maximize" instead of a fixed strength. The ID tables
can't be trusted here: U-Boot lists the Hynix ID with 56-bit ECC per
1 KiB, Linux with 40 bits, and the Toshiba part isn't in either. The
maximum that fits in the OOB area is 56 bits on the Hynix (1664 OOB
bytes, the strength NextThing Co.'s images use) and 40 bits on the
Toshiba (1280 OOB bytes), and Linux's sunxi driver computes the same
maximum, so U-Boot and Linux agree on the layout.

Leave out nand-on-flash-bbt for now: when the NAND core finds no bad
block table it writes one to the last blocks during probe, and
enabling the controller should not write to the NAND by itself.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a CHIP with the Hynix NAND: 'nand info' shows 16 KiB pages,
1664 OOB bytes and 4 MiB blocks, 'nand bad' lists the same 8 factory
bad blocks as NextThing Co.'s kernel, and U-Boot reads what Linux 7.3
wrote with 56-bit ECC.
---
 arch/arm/dts/sun5i-r8-chip-u-boot.dtsi | 34 ++++++++++++++++++++++++++++++++++
 board/sunxi/MAINTAINERS                |  1 +
 2 files changed, 35 insertions(+)

diff --git a/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi b/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi
new file mode 100644
index 00000000000..1ac4fd44e46
--- /dev/null
+++ b/arch/arm/dts/sun5i-r8-chip-u-boot.dtsi
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * U-Boot additions for the NextThing Co. CHIP (Allwinner R8).
+ *
+ * The upstream (Linux) DT has no NAND node, because mainline Linux UBI
+ * refuses MLC NAND unless the partition is in SLC mode.
+ *
+ * The CHIP shipped with two MLC NANDs, so the ECC strength is not pinned:
+ * "nand-ecc-maximize" picks the strongest ECC with 1 KiB steps that fits the
+ * OOB area. That gives 56 bits on the 8 GiB Hynix H27UCG8T2ETR-BC (1664 OOB
+ * bytes per 16 KiB page), the strength the NTC images use, and 40 bits on the
+ * 4 GiB Toshiba TC58TEG5DCLTA00 (1280 OOB bytes). The ID tables do not agree
+ * on the Hynix part (56 bits in U-Boot, 40 in Linux), while the Linux sunxi
+ * driver computes the same maximum, so both see the same layout.
+ *
+ * No "nand-on-flash-bbt" for now: when no table is found, the NAND core
+ * writes one to the last blocks during probe. Add it back only after a
+ * full raw backup of the NAND exists.
+ */
+
+#include "sunxi-u-boot.dtsi"
+
+&nfc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&nand_pins>, <&nand_cs0_pin>, <&nand_rb0_pin>;
+	status = "okay";
+
+	nand@0 {
+		reg = <0>;
+		allwinner,rb = <0>;
+		nand-ecc-mode = "hw";
+		nand-ecc-maximize;
+	};
+};
diff --git a/board/sunxi/MAINTAINERS b/board/sunxi/MAINTAINERS
index 344f52ea325..a3e77b2123a 100644
--- a/board/sunxi/MAINTAINERS
+++ b/board/sunxi/MAINTAINERS
@@ -27,6 +27,7 @@ F:	configs/Auxtek-T003_defconfig
 F:	configs/Auxtek-T004_defconfig
 F:	configs/CHIP_defconfig
 F:	configs/CHIP_pro_defconfig
+F:	arch/arm/dts/sun5i-r8-chip-u-boot.dtsi
 F:	configs/difrnce_dit4350_defconfig
 F:	configs/Empire_electronix_d709_defconfig
 F:	configs/Empire_electronix_m712_defconfig

-- 
2.56.1

