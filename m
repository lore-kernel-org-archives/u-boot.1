Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF63606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 14:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ASu0nKNI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtfjN+ks
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CFB680F66;
	Sun, 20 Dec 2026 14:17:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZMcTi_21DJ7; Sun, 20 Dec 2026 14:17:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 24B5D80F70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797776272;
	b=g/pnBpMAdGyM/Fb0f87yo9RBcmxMdRAxTBUxn2cbVxCegLGfimBKUbLig7wzZdLLR78A
	 YxxkJ/RwzqZbpIWNziC/SJdR1yFG4cok14aSgo3Waysw2JiXUiDQBe2iHnQrQG1QhJujK
	 A0APm6Kj30208gbXurLg+qX3f3Lfzuu0cene3HAviyBX/goaMMkQUuhbTt1X0LcxYkcg7
	 tMAOL+7POBEjZCmlzc+EJQ7iL6RoE8/7XBDaUqYmMCP+npJQOyYha4/fVonY/mkEABU4c
	 n1zxeV7U474ADgN9XKyl0CMdfYTBv7BXs4PhtjwLYNgd1LO9Vao1Gnrdel9oL93mvPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797776272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Oxj9Sm1+EevxGrIMwamA6DJ5PZSYIOcFgPAGObym48k=;
	b=p3PnelrIgbIoWCG/IOGBt6Udx4bBLwY+a4x8sp9f2p6o15FbcNnclkukLsnIfdkSOlVG
	 wwP/oHc5T/BvCSI9+VzZELyRS80/ttvvj3f809Qjd6ib75xOGpgwtPqBfS5laIKObqsCp
	 XJ3DBpBCvYkQ4RmK6T/ztB0lL8p9noBDYzmEkPJCJahJZUTMYN2WB1cbYse8JukZxAknb
	 YEATrm97KVj81LWH/PAcbzaZPoetoRmMBnl6MZ/2XeNerTeBmiAet0egPERoi5u/qqRQm
	 Cek7/Lzk1vjdeBF/rkEMkXRbQLpI9gQyJcolVkgVqMwq0rxIP4u3c7IVfUa27J3NXNA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797776272;
	bh=Oxj9Sm1+EevxGrIMwamA6DJ5PZSYIOcFgPAGObym48k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ASu0nKNImQTS77ewvewjenrhgsb4a8QAQTUgDnoKrkjoGrduvS4Cr8vK1DzE9YF0n
	 CPLpN3/Hok1J1C1MC39KtFB0fIZlDsRQBHMg/JQg2g4e17qBaxHq0vupW6Q40BS/qN
	 OOzWNQ9SpiRPhTZYJ8+K4fkLI2B/gZtshi2+UM4BnyweNNcW41vPGyuY5+oxz7kXWa
	 FRMUUA85IodyZqHnD7PvY5euoWUDZD/w4MsounFvnsZa5VkDmgLT2stG1YPexTAh3S
	 ceviw1aeNrg05FkziST7GFuO8tEIZfqwhI/RKXGzgN5Y8GI7tRFmdb8RVMGfXzipIv
	 2Nc+1GUg2ibzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24B5D80F70;
	Sun, 20 Dec 2026 14:17:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D71AF3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 14:17:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0AE1040904
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 14:17:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bRkm-MNOlQos for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 14:17:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A9C5B40607
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wtfjN+ks
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A9C5B40607
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 14:17:47 +0000 (UTC)
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so5207984c88.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 06:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797776266; x=1798381066;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Oxj9Sm1+EevxGrIMwamA6DJ5PZSYIOcFgPAGObym48k=;
 b=wtfjN+ksnzUF7H44Z8yij/TEe9iCqfF7V3Ojcn4TrRZ34ux3e44dezEnPB2DfleWph
 167CXN7zM6qeXOLp9ur/IJsfb81pTD+FQ11vfE4ZV9Kd+qXsZx1mVz9xvuLjqP3L8+Vb
 B8gzg71EY0QfkPzwANuyJFVyoxQH2CA19Da7rMdA7O/YztqyV+JCdkiNDVKEmLpxBuy7
 pbqd1GKd8vJdRO+wzF5+/bbsk8HYMusDuc/yZaO1e2bjaIDg5YUtoR26N0P4Y9dJjRDe
 XRlrzjohRZc0Yrid+vld7iAt2UslGE5zQxtPXZRo2YUH9ikXpF0JwmfQwmR84Et9XQrH
 M0YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797776266; x=1798381066;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Oxj9Sm1+EevxGrIMwamA6DJ5PZSYIOcFgPAGObym48k=;
 b=vDUCjWy6fXqf4z3hk0SS4EageRmOsQ2enXWC73ZRCD1EZDCHWn7QbZoC30zSxx7mO9
 1PnSPm2ZRS7aLduND40rNynGGrvA0aqqouCPyWbj2r9u39o+All3nE5okgu9fKcclSIF
 xqAteVgvIN+gU5VoYne80GaizAdR92b3LxjL0p+Are8QrQRmIwjtc2aUxzOFjelPwFsC
 0DFaj6HaasnKaC4uG8XgLSYmkht/v9VN3bxIx3mHpqaxUDY/7a6+KxGWxEgd0O7c4QJU
 o4IhAfWKzntYteE31MO3m7VlJzf1VTx/1YGWIP3jgp0Zx8JI02F7TVP/025OlX+o6wTZ
 n5yw==
X-Forwarded-Encrypted: i=1;
 AL+hErFjOBU3Sdy9Ceu6LVIuAugNT0dTO0KRB2p9T6Tjp27p6XDa66q9ItK9A2NzgbkXPisy3pcF8fM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHY9fNJoWLTefb/ILC+wRLxFy7ZKqMs8FT+EWleuLAUiyAZH9dw
 1ceZj/1Zjapka8OKKIcfD1NuVtZ3x5Q2prbzkAA0sZmyJAg/Ds0y0tp5
X-Gm-Gg: AZFdTZezxr7WIRAxZAtPDFbWMyu09kU8MWCaCzS322LKv3oxfYNNFqoPk09hCHB9nPF
 2IEx+icN7ybiHcIcPa2A+CMXV/Ds1WrQF4gYow+ZcEOVKC+4LzC/2IhAsuCsOXpw8bBdL3u1uiR
 Mlgjdnd/N6oXh44kMexsbHM2wd/+Md76HfRAnhE/zKxjnUZ5n9QqQWbeQUtjMHTzEGg6Mu57/Ap
 z63DGbC29opQtsRqACypHz42XNlphPlvM1MWGGa+fkVdpVGiQ5H73Fh43o/47rYuHn9DsIi+mYg
 A3t8AxbxtoRpjPdkVWDU8BCCfItufZX+I+CTJhKKF6s9FPWeXQA6qLP+PenJbT9sB1pmzAmph/W
 9A8sd6/WMbO4rppmI/bFs72L58C8yRYVgYGyeujDZB46GvQYc1FowTn24cZyLUpwFsxyEenJfBu
 tKmiwK2Pw7jnWhQS9VYmDIZi8Hi6qufsIcpYLuYznmV+ubTr3XMu9iMbeG3/NAGj9Ci9uZiobUL
 GUuDE3MfQQfjbU3RfKp4o4b8RR5n8+QcklPPw+CMzTIotzAutUkNeXpRElSCaMJOj/VvA9IE+MN
 4n/OsoNvAK/X3aBERwf+AtYmARm7LL7PUhJL4W9UvJTlMrOoKADbSmPkstHrL+keWWdeYrOErxx
 VHGbZExo6eDCcCm57/fGQ
X-Received: by 2002:a05:701a:6953:20b0:1b7:72bd:c9b8 with SMTP id
 a92af1059eb24-1c14a3750b7mr4466725c88.4.1797776266253; 
 Sun, 20 Dec 2026 06:17:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c158ade5bfsm15807635c88.1.2026.12.20.06.17.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 06:17:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [RFC PATCH v4 04/11] pinctrl: rockchip: Add RV1106 support
Date: Sun, 20 Dec 2026 14:17:31 +0000
Message-ID: <20261220141733.2541729-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3573f841c5966d86c8853d99a74056a100d5ceab.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
 <3573f841c5966d86c8853d99a74056a100d5ceab.1796900951.git.angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Thu, 10 Dec 2026, Angelo Compagnucci wrote:
> +	if (bank->iomux[iomux_num].type & IOMUX_SOURCE_PMU)
> +		regmap = priv->regmap_pmu;
> +	else
> +		regmap = priv->regmap_base;
[...]
> +#define RV1106_DRV_GPIO0_OFFSET		0x10
> +#define RV1106_DRV_GPIO1_OFFSET		0x80
> +#define RV1106_DRV_GPIO2_OFFSET		0x100c0
> +#define RV1106_DRV_GPIO3_OFFSET		0x20100
> +#define RV1106_DRV_GPIO4_OFFSET		0x30020

When the series moves to OF_UPSTREAM, this driver gets the RV1106
devicetree from Linux (my v4 series, the one you linked on 05/11),
which describes the IOC per GPIO bank: gpio0_ioc at 0xff388000,
gpio1_ioc to gpio4_ioc from 0xff538000 in 0x10000 steps, 0x8000 each.
Each bank's node names its IOC by a rockchip,grf phandle; the pinctrl
node has rockchip,grf = <&gpio1_ioc> and no rockchip,pmu. Linux's
pinctrl-rockchip already looks the IOC up per bank for the RV1106
(bank->regmap_ioc).

With that devicetree, priv->regmap_pmu stays NULL here, and the offsets
of banks 2-4 above fall outside gpio1_ioc. The mux read in the core
(rockchip_get_mux(), used by "gpio status") has the same problem.

The patch below does it Linux's way now, so nothing changes when
OF_UPSTREAM comes:

- rv1106.dtsi describes the IOCs as Linux's does, and the Mini A and
  Mini B -u-boot.dtsi keep the banks and their IOCs in SPL
- the core looks up each bank's IOC (by gpio alias, else node order, as
  Linux; the RV1103 has no gpio2) and reads the mux through it
- the RV1106 driver uses offsets inside each bank's block, Linux's
  values, and returns -EINVAL for a bank without its IOC

It is one patch so the tree builds at each step. If you fold it in, it
spreads over 04/11 (the driver and core), 05/11 (rv1106.dtsi), 08/11
(the Mini B -u-boot.dtsi, with 10/11 squashed in) and 11/11 (the Mini
A's); a Co-developed-by with my Signed-off-by is fine where it lands.
04/11's message would then say, instead of the PMU regmap sentence:

  The RV1103 is a package variant of the RV1106 and shares this driver.
  Each GPIO bank has its own IOC block, GPIO0's in the PMU domain, named
  by the rockchip,grf phandle in the bank's node, as in Linux.

Tested on a Luckfox Pico Ultra W (RV1106G3, 8-bit eMMC), U-Boot from
RAM over USB (maskrom), on v2027.01-rc4 + your v4 + our board patches
(USB gadget for DFU, eMMC boot, OTP MAC; the Ultra W's SPL tags the
banks and IOCs as the Mini B's do below):

- with your rv1106.dtsi as changed below: SPL and U-Boot come up, the
  eMMC reads the GPT and ext4, DFU to RAM works, Linux boots, and "gpio
  status -a" shows the eMMC and UART2 pins as functions
- with the devicetree from Linux (my v4 dtsi plus not yet posted USB
  and OTP nodes, copied into dts/upstream, OF_UPSTREAM): the same
- Pico Mini A and Mini B defconfigs: build-tested only (no RV1103 board
  at hand); the Mini B's SPL dtb holds gpio0/1/3/4 and their IOCs
- firefly-rk3288, evb-rk3229, rock5b-rk3588 build without warnings; the
  core's new code is only built in with the RV1106 (RK3288 SPL +40
  bytes, the new pointer in each bank)

The patch was written with an AI coding assistant (Claude); I reviewed
it and ran the tests above.

Thanks,
Weihong

-- >8 --
Subject: [PATCH] pinctrl: rockchip: rv1106: Look up each bank's IOC

The RV1106 devicetree in Linux gives each GPIO bank its own IOC syscon
(gpio0_ioc in the PMU domain, gpio1_ioc to gpio4_ioc), named by a
rockchip,grf phandle in the bank's node, with no rockchip,pmu, and
Linux's pinctrl driver looks the IOC up per bank. With that devicetree
this driver would write GPIO0 through a NULL regmap_pmu and banks 2-4
outside gpio1_ioc, whose window is 0x8000: their offsets assume one IOC
syscon spanning banks 1-4.

Describe the IOCs as Linux does here too, and take them per bank: the
core looks up each bank's rockchip,grf when the SoC asks for it
(bank_ioc) and reads the mux through it, and the RV1106 driver uses
offsets inside each bank's block (Linux's values), failing with -EINVAL
for a bank whose IOC is missing rather than writing elsewhere. As in
Linux, only pins 0-6 of GPIO0 have a drive-strength register. The
boards' SPL keeps the banks and their IOCs.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Notes:
- The bootph lines are in the boards' -u-boot.dtsi, not rv1106-u-boot.dtsi:
  the RV1103 deletes gpio2, so &gpio2 can't be named at SoC level.
- checkpatch's "use the livetree API" on fdtdec_get_alias_seq(): the
  helper takes the live tree first; dev_read_alias_seq() would need the
  bank devices bound, which SPL without GPIO support doesn't do.
- -ENOTSUPP for GPIO0's drive on pins 7+ as in Linux and as this file's
  set_pull already returns.

diff --git a/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi b/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
index 8abb8b567..db3471764 100644
--- a/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
+++ b/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
@@ -21,11 +21,35 @@
 	bootph-all;
 };
 
-&pmuioc {
+&gpio0_ioc {
 	bootph-all;
 };
 
-&ioc {
+&gpio1_ioc {
+	bootph-all;
+};
+
+&gpio3_ioc {
+	bootph-all;
+};
+
+&gpio4_ioc {
+	bootph-all;
+};
+
+&gpio0 {
+	bootph-all;
+};
+
+&gpio1 {
+	bootph-all;
+};
+
+&gpio3 {
+	bootph-all;
+};
+
+&gpio4 {
 	bootph-all;
 };
 
diff --git a/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi b/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
index 22b61e665..2f2650df3 100644
--- a/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
+++ b/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
@@ -21,11 +21,35 @@
 	bootph-all;
 };
 
-&pmuioc {
+&gpio0_ioc {
 	bootph-all;
 };
 
-&ioc {
+&gpio1_ioc {
+	bootph-all;
+};
+
+&gpio3_ioc {
+	bootph-all;
+};
+
+&gpio4_ioc {
+	bootph-all;
+};
+
+&gpio0 {
+	bootph-all;
+};
+
+&gpio1 {
+	bootph-all;
+};
+
+&gpio3 {
+	bootph-all;
+};
+
+&gpio4 {
 	bootph-all;
 };
 
diff --git a/arch/arm/dts/rv1106.dtsi b/arch/arm/dts/rv1106.dtsi
index 28e856ab2..2713b67cc 100644
--- a/arch/arm/dts/rv1106.dtsi
+++ b/arch/arm/dts/rv1106.dtsi
@@ -78,9 +78,9 @@
 		interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_HIGH)>;
 	};
 
-	pmuioc: syscon@ff388000 {
-		compatible = "rockchip,rv1106-pmuioc", "syscon";
-		reg = <0xff388000 0x1000>;
+	gpio0_ioc: syscon@ff388000 {
+		compatible = "rockchip,rv1106-gpio0-ioc", "syscon";
+		reg = <0xff388000 0x8000>;
 	};
 
 	cru: clock-controller@ff3a0000 {
@@ -191,9 +191,24 @@
 		status = "disabled";
 	};
 
-	ioc: syscon@ff538000 {
-		compatible = "rockchip,rv1106-ioc", "syscon";
-		reg = <0xff538000 0x40000>;
+	gpio1_ioc: syscon@ff538000 {
+		compatible = "rockchip,rv1106-gpio1-ioc", "syscon";
+		reg = <0xff538000 0x8000>;
+	};
+
+	gpio2_ioc: syscon@ff548000 {
+		compatible = "rockchip,rv1106-gpio2-ioc", "syscon";
+		reg = <0xff548000 0x8000>;
+	};
+
+	gpio3_ioc: syscon@ff558000 {
+		compatible = "rockchip,rv1106-gpio3-ioc", "syscon";
+		reg = <0xff558000 0x8000>;
+	};
+
+	gpio4_ioc: syscon@ff568000 {
+		compatible = "rockchip,rv1106-gpio4-ioc", "syscon";
+		reg = <0xff568000 0x8000>;
 	};
 
 	wdt: watchdog@ff5a0000 {
@@ -250,8 +265,7 @@
 
 	pinctrl: pinctrl {
 		compatible = "rockchip,rv1106-pinctrl";
-		rockchip,grf = <&ioc>;
-		rockchip,pmu = <&pmuioc>;
+		rockchip,grf = <&gpio1_ioc>;
 		#address-cells = <1>;
 		#size-cells = <1>;
 		ranges;
@@ -267,6 +281,7 @@
 			gpio-ranges = <&pinctrl 0 0 32>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+			rockchip,grf = <&gpio0_ioc>;
 		};
 
 		gpio1: gpio@ff530000 {
@@ -280,6 +295,7 @@
 			gpio-ranges = <&pinctrl 0 32 32>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+			rockchip,grf = <&gpio1_ioc>;
 		};
 
 		gpio2: gpio@ff540000 {
@@ -293,6 +309,7 @@
 			gpio-ranges = <&pinctrl 0 64 32>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+			rockchip,grf = <&gpio2_ioc>;
 		};
 
 		gpio3: gpio@ff550000 {
@@ -306,6 +323,7 @@
 			gpio-ranges = <&pinctrl 0 96 32>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+			rockchip,grf = <&gpio3_ioc>;
 		};
 
 		gpio4: gpio@ff560000 {
@@ -319,6 +337,7 @@
 			gpio-ranges = <&pinctrl 0 128 32>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+			rockchip,grf = <&gpio4_ioc>;
 		};
 	};
 };
diff --git a/drivers/pinctrl/rockchip/pinctrl-rockchip-core.c b/drivers/pinctrl/rockchip/pinctrl-rockchip-core.c
index 957dcb520..6d2a9f6de 100644
--- a/drivers/pinctrl/rockchip/pinctrl-rockchip-core.c
+++ b/drivers/pinctrl/rockchip/pinctrl-rockchip-core.c
@@ -5,6 +5,7 @@
 
 #include <dm.h>
 #include <log.h>
+#include <dm/of_access.h>
 #include <dm/pinctrl.h>
 #include <regmap.h>
 #include <syscon.h>
@@ -139,6 +140,12 @@ static int rockchip_get_mux(struct rockchip_pin_bank *bank, int pin)
 	else
 		regmap = priv->regmap_base;
 
+	if (IS_ENABLED(CONFIG_ROCKCHIP_RV1106) && priv->ctrl->bank_ioc) {
+		if (!bank->regmap_ioc)
+			return -EINVAL;
+		regmap = bank->regmap_ioc;
+	}
+
 	/* get basic quadrupel of mux registers and the correct reg inside */
 	mux_type = bank->iomux[iomux_num].type;
 	reg = bank->iomux[iomux_num].offset;
@@ -638,6 +645,73 @@ static struct rockchip_pin_ctrl *rockchip_pinctrl_get_soc_data(struct udevice *d
 	return ctrl;
 }
 
+static int rockchip_pinctrl_gpio_alias(ofnode node)
+{
+	int seq;
+
+	if (ofnode_is_np(node))
+		return of_alias_get_id(ofnode_to_np(node), "gpio");
+	if (fdtdec_get_alias_seq(ofnode_to_fdt(node), "gpio",
+				 ofnode_to_offset(node), &seq))
+		return -ENOENT;
+
+	return seq;
+}
+
+/*
+ * On SoCs whose GPIO banks each have their own IOC block, the bank's node
+ * names it by a rockchip,grf phandle, as in Linux. The bank is the node's
+ * gpio alias, else its position among the gpio-bank nodes, as in Linux.
+ * A bank whose IOC is not found keeps no regmap: its pins fail to
+ * configure, not the whole controller.
+ */
+static void rockchip_pinctrl_get_bank_iocs(struct udevice *dev,
+					   struct rockchip_pin_ctrl *ctrl)
+{
+	ofnode child, ioc;
+	int i = 0, id, j;
+
+	for (j = 0; j < ctrl->nr_banks; j++)
+		ctrl->pin_banks[j].regmap_ioc = NULL;
+
+	dev_for_each_subnode(child, dev) {
+		struct rockchip_pin_bank *bank = NULL;
+		struct regmap *regmap;
+
+		if (!ofnode_device_is_compatible(child, "rockchip,gpio-bank"))
+			continue;
+
+		id = rockchip_pinctrl_gpio_alias(child);
+		if (id < 0)
+			id = i;
+		i++;
+
+		for (j = 0; j < ctrl->nr_banks; j++) {
+			if (ctrl->pin_banks[j].bank_num == id) {
+				bank = &ctrl->pin_banks[j];
+				break;
+			}
+		}
+		if (!bank)
+			continue;
+
+		ioc = ofnode_parse_phandle(child, "rockchip,grf", 0);
+		if (!ofnode_valid(ioc)) {
+			log_warning("%s: no rockchip,grf\n",
+				    ofnode_get_name(child));
+			continue;
+		}
+
+		regmap = syscon_node_to_regmap(ioc);
+		if (IS_ERR(regmap)) {
+			log_warning("%s: no IOC regmap\n",
+				    ofnode_get_name(child));
+			continue;
+		}
+		bank->regmap_ioc = regmap;
+	}
+}
+
 int rockchip_pinctrl_probe(struct udevice *dev)
 {
 	struct rockchip_pinctrl_priv *priv = dev_get_priv(dev);
@@ -675,5 +749,8 @@ int rockchip_pinctrl_probe(struct udevice *dev)
 	}
 
 	priv->ctrl = ctrl;
+	if (IS_ENABLED(CONFIG_ROCKCHIP_RV1106) && ctrl->bank_ioc)
+		rockchip_pinctrl_get_bank_iocs(dev, ctrl);
+
 	return 0;
 }
diff --git a/drivers/pinctrl/rockchip/pinctrl-rockchip.h b/drivers/pinctrl/rockchip/pinctrl-rockchip.h
index 568e6024b..c8f9f8a15 100644
--- a/drivers/pinctrl/rockchip/pinctrl-rockchip.h
+++ b/drivers/pinctrl/rockchip/pinctrl-rockchip.h
@@ -283,6 +283,7 @@ struct rockchip_pin_bank {
 	enum rockchip_pin_pull_type	pull_type[4];
 	u32				recalced_mask;
 	u32				route_mask;
+	struct regmap			*regmap_ioc;
 };
 
 #define PIN_BANK(id, pins, label)			\
@@ -511,6 +512,8 @@ struct rockchip_pin_ctrl {
 	u32				niomux_recalced;
 	struct rockchip_mux_route_data *iomux_routes;
 	u32				niomux_routes;
+	/* each bank has its own IOC block: rockchip,grf in its gpio node */
+	bool				bank_ioc;
 
 	int	(*set_mux)(struct rockchip_pin_bank *bank,
 			   int pin, int mux);
diff --git a/drivers/pinctrl/rockchip/pinctrl-rv1106.c b/drivers/pinctrl/rockchip/pinctrl-rv1106.c
index 5c3ad3ed0..4b838922b 100644
--- a/drivers/pinctrl/rockchip/pinctrl-rv1106.c
+++ b/drivers/pinctrl/rockchip/pinctrl-rv1106.c
@@ -12,19 +12,30 @@
 
 #include "pinctrl-rockchip.h"
 
+/*
+ * Each GPIO bank has its own IOC block, GPIO0's in the PMU domain; the
+ * devicetree names it by the bank's rockchip,grf (bank->regmap_ioc). The
+ * offsets below are inside each bank's block.
+ */
+static struct regmap *rv1106_bank_regmap(struct rockchip_pin_bank *bank)
+{
+	if (!bank->regmap_ioc)
+		debug("gpio%d: no IOC regmap\n", bank->bank_num);
+
+	return bank->regmap_ioc;
+}
+
 static int rv1106_set_mux(struct rockchip_pin_bank *bank, int pin, int mux)
 {
-	struct rockchip_pinctrl_priv *priv = bank->priv;
 	int iomux_num = (pin / 8);
 	struct regmap *regmap;
 	u32 data, rmask;
 	int reg, mask;
 	u8 bit;
 
-	if (bank->iomux[iomux_num].type & IOMUX_SOURCE_PMU)
-		regmap = priv->regmap_pmu;
-	else
-		regmap = priv->regmap_base;
+	regmap = rv1106_bank_regmap(bank);
+	if (!regmap)
+		return -EINVAL;
 
 	reg = bank->iomux[iomux_num].offset;
 	if ((pin % 8) >= 4)
@@ -41,45 +52,31 @@ static int rv1106_set_mux(struct rockchip_pin_bank *bank, int pin, int mux)
 
 #define RV1106_DRV_BITS_PER_PIN		8
 #define RV1106_DRV_PINS_PER_REG		2
-#define RV1106_DRV_GPIO0_OFFSET		0x10
-#define RV1106_DRV_GPIO1_OFFSET		0x80
-#define RV1106_DRV_GPIO2_OFFSET		0x100c0
-#define RV1106_DRV_GPIO3_OFFSET		0x20100
-#define RV1106_DRV_GPIO4_OFFSET		0x30020
+#define RV1106_PULL_BITS_PER_PIN	2
+#define RV1106_PULL_PINS_PER_REG	8
+#define RV1106_SMT_BITS_PER_PIN		1
+#define RV1106_SMT_PINS_PER_REG		8
+
+static const int rv1106_drv_offsets[] = { 0x10, 0x80, 0xc0, 0x100, 0x20 };
+static const int rv1106_pull_offsets[] = { 0x38, 0x1c0, 0x1d0, 0x1e0, 0x70 };
+static const int rv1106_smt_offsets[] = { 0x40, 0x280, 0x290, 0x2a0, 0xa0 };
 
 static int rv1106_calc_drv_reg_and_bit(struct rockchip_pin_bank *bank,
 				       int pin_num, struct regmap **regmap,
 				       int *reg, u8 *bit)
 {
-	struct rockchip_pinctrl_priv *priv = bank->priv;
-
-	/* GPIO0_IOC is located in the PMU */
-	switch (bank->bank_num) {
-	case 0:
-		*regmap = priv->regmap_pmu;
-		*reg = RV1106_DRV_GPIO0_OFFSET;
-		break;
-	case 1:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_DRV_GPIO1_OFFSET;
-		break;
-	case 2:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_DRV_GPIO2_OFFSET;
-		break;
-	case 3:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_DRV_GPIO3_OFFSET;
-		break;
-	case 4:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_DRV_GPIO4_OFFSET;
-		break;
-	default:
-		printf("unsupported bank_num %d\n", bank->bank_num);
+	if (bank->bank_num >= ARRAY_SIZE(rv1106_drv_offsets))
+		return -EINVAL;
+
+	/* Only pins 0-6 of GPIO0 have drive-strength registers */
+	if (bank->bank_num == 0 && pin_num > 6)
+		return -ENOTSUPP;
+
+	*regmap = rv1106_bank_regmap(bank);
+	if (!*regmap)
 		return -EINVAL;
-	}
 
+	*reg = rv1106_drv_offsets[bank->bank_num];
 	*reg += ((pin_num / RV1106_DRV_PINS_PER_REG) * 4);
 	*bit = pin_num % RV1106_DRV_PINS_PER_REG;
 	*bit *= RV1106_DRV_BITS_PER_PIN;
@@ -108,47 +105,18 @@ static int rv1106_set_drive(struct rockchip_pin_bank *bank,
 	return regmap_update_bits(regmap, reg, rmask, data);
 }
 
-#define RV1106_PULL_BITS_PER_PIN	2
-#define RV1106_PULL_PINS_PER_REG	8
-#define RV1106_PULL_GPIO0_OFFSET	0x38
-#define RV1106_PULL_GPIO1_OFFSET	0x1c0
-#define RV1106_PULL_GPIO2_OFFSET	0x101d0
-#define RV1106_PULL_GPIO3_OFFSET	0x201e0
-#define RV1106_PULL_GPIO4_OFFSET	0x30070
-
 static int rv1106_calc_pull_reg_and_bit(struct rockchip_pin_bank *bank,
 					int pin_num, struct regmap **regmap,
 					int *reg, u8 *bit)
 {
-	struct rockchip_pinctrl_priv *priv = bank->priv;
-
-	/* GPIO0_IOC is located in the PMU */
-	switch (bank->bank_num) {
-	case 0:
-		*regmap = priv->regmap_pmu;
-		*reg = RV1106_PULL_GPIO0_OFFSET;
-		break;
-	case 1:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_PULL_GPIO1_OFFSET;
-		break;
-	case 2:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_PULL_GPIO2_OFFSET;
-		break;
-	case 3:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_PULL_GPIO3_OFFSET;
-		break;
-	case 4:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_PULL_GPIO4_OFFSET;
-		break;
-	default:
-		printf("unsupported bank_num %d\n", bank->bank_num);
+	if (bank->bank_num >= ARRAY_SIZE(rv1106_pull_offsets))
 		return -EINVAL;
-	}
 
+	*regmap = rv1106_bank_regmap(bank);
+	if (!*regmap)
+		return -EINVAL;
+
+	*reg = rv1106_pull_offsets[bank->bank_num];
 	*reg += ((pin_num / RV1106_PULL_PINS_PER_REG) * 4);
 	*bit = pin_num % RV1106_PULL_PINS_PER_REG;
 	*bit *= RV1106_PULL_BITS_PER_PIN;
@@ -186,48 +154,19 @@ static int rv1106_set_pull(struct rockchip_pin_bank *bank,
 	return regmap_update_bits(regmap, reg, rmask, data);
 }
 
-#define RV1106_SMT_BITS_PER_PIN		1
-#define RV1106_SMT_PINS_PER_REG		8
-#define RV1106_SMT_GPIO0_OFFSET		0x40
-#define RV1106_SMT_GPIO1_OFFSET		0x280
-#define RV1106_SMT_GPIO2_OFFSET		0x10290
-#define RV1106_SMT_GPIO3_OFFSET		0x202a0
-#define RV1106_SMT_GPIO4_OFFSET		0x300a0
-
 static int rv1106_calc_schmitt_reg_and_bit(struct rockchip_pin_bank *bank,
 					   int pin_num,
 					   struct regmap **regmap,
 					   int *reg, u8 *bit)
 {
-	struct rockchip_pinctrl_priv *priv = bank->priv;
-
-	/* GPIO0_IOC is located in the PMU */
-	switch (bank->bank_num) {
-	case 0:
-		*regmap = priv->regmap_pmu;
-		*reg = RV1106_SMT_GPIO0_OFFSET;
-		break;
-	case 1:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_SMT_GPIO1_OFFSET;
-		break;
-	case 2:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_SMT_GPIO2_OFFSET;
-		break;
-	case 3:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_SMT_GPIO3_OFFSET;
-		break;
-	case 4:
-		*regmap = priv->regmap_base;
-		*reg = RV1106_SMT_GPIO4_OFFSET;
-		break;
-	default:
-		printf("unsupported bank_num %d\n", bank->bank_num);
+	if (bank->bank_num >= ARRAY_SIZE(rv1106_smt_offsets))
+		return -EINVAL;
+
+	*regmap = rv1106_bank_regmap(bank);
+	if (!*regmap)
 		return -EINVAL;
-	}
 
+	*reg = rv1106_smt_offsets[bank->bank_num];
 	*reg += ((pin_num / RV1106_SMT_PINS_PER_REG) * 4);
 	*bit = pin_num % RV1106_SMT_PINS_PER_REG;
 	*bit *= RV1106_SMT_BITS_PER_PIN;
@@ -257,11 +196,12 @@ static int rv1106_set_schmitt(struct rockchip_pin_bank *bank,
 }
 
 static struct rockchip_pin_bank rv1106_pin_banks[] = {
-	PIN_BANK_IOMUX_FLAGS(0, 32, "gpio0",
-			     IOMUX_WIDTH_4BIT | IOMUX_SOURCE_PMU,
-			     IOMUX_WIDTH_4BIT | IOMUX_SOURCE_PMU,
-			     IOMUX_WIDTH_4BIT | IOMUX_SOURCE_PMU,
-			     IOMUX_WIDTH_4BIT | IOMUX_SOURCE_PMU),
+	PIN_BANK_IOMUX_FLAGS_OFFSET(0, 32, "gpio0",
+				    IOMUX_WIDTH_4BIT,
+				    IOMUX_WIDTH_4BIT,
+				    IOMUX_WIDTH_4BIT,
+				    IOMUX_WIDTH_4BIT,
+				    0, 0x08, 0x10, 0x18),
 	PIN_BANK_IOMUX_FLAGS_OFFSET(1, 32, "gpio1",
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
@@ -273,19 +213,19 @@ static struct rockchip_pin_bank rv1106_pin_banks[] = {
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
-				    0x10020, 0x10028, 0, 0),
+				    0x20, 0x28, 0, 0),
 	PIN_BANK_IOMUX_FLAGS_OFFSET(3, 32, "gpio3",
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
-				    0x20040, 0x20048, 0x20050, 0x20058),
+				    0x40, 0x48, 0x50, 0x58),
 	PIN_BANK_IOMUX_FLAGS_OFFSET(4, 24, "gpio4",
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
 				    IOMUX_WIDTH_4BIT,
 				    0,
-				    0x30000, 0x30008, 0x30010, 0),
+				    0, 0x08, 0x10, 0),
 };
 
 static const struct rockchip_pin_ctrl rv1106_pin_ctrl = {
@@ -297,6 +237,7 @@ static const struct rockchip_pin_ctrl rv1106_pin_ctrl = {
 	.set_pull		= rv1106_set_pull,
 	.set_drive		= rv1106_set_drive,
 	.set_schmitt		= rv1106_set_schmitt,
+	.bank_ioc		= true,
 };
 
 static const struct udevice_id rv1106_pinctrl_ids[] = {
