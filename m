Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC02606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SyaWKAwk;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=h3s+PaqE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CA2B60A9F;
	Fri, 11 Dec 2026 13:38:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d1ZOz52c7B3j; Fri, 11 Dec 2026 13:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D28660ADB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996293;
	b=Yv0saG7FqCQliO/msDB+Rb9xF2DCYGAMPS2PnhctE/W1vfkUph+wK0nhbB/8ENxdGLRF
	 WL1DvWYaScBzuRIiXpwKfVHycGcdpl9mHuJyWdKolrD13YADnP+ky3OrJa8Y2EYDCMW3T
	 t49RPN+NbWGwlWm44Yvrbi3MeDWbigkGxbkxRM6NXnz9/OfmoKSFngnZABPwIIs4FCv3l
	 jLu5OlNtXLfg1UX9WQatuPQcfgnfp+KJs5njz+c7dd7Nc3zgqOoI88OSnuJhtst+ONxBn
	 VQM7WSyDiIXslfDnVjMaNJCGb8eps1nUtYbB9PjMKtmKuHCUGru6UIpEujn5Qc078kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=E8zwaKf4MhH8pwIJc8frjZu6SFt8RJ6frkGLzrtQJyI=;
	b=lhPUfzmVLeNKJOpevzanX+F+9taHkTTFdL5Z36xp18ZjuGhij/XJr/jUfVuvM9Ybn/g0
	 VuQF4Hgl8ilt3fGAatBa6BWFRhUilDfIw1uZwo1ZGUwjNs4EdmlR2k5GRVhDWxnySWhT0
	 l6wsrhNmmx3cLC6z/fPW9C3OBmOzuLKxfaU/cvd3hyDrbFuc8dKsuiB35NrXp3Go0RsL3
	 pdVkaQ4NiPmybnPHmoMkim1PEptUs3FRYRk+gXfSb5uwLTQUFUk16kjsXvIEssd90PVHE
	 9iaeCrOwO7wfS7w2FwFOI4JUsHuQNf/mFiUgZY0wl2x9qBjtBQ9KFynNt16TqhpE1JA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996293;
	bh=E8zwaKf4MhH8pwIJc8frjZu6SFt8RJ6frkGLzrtQJyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SyaWKAwkLHg1foQeyxKq/iQuavrmNN4a1YpeqSsdV5mnMiJKKqxBoUfD7d7j04w9W
	 grEViKOmS68guLggO0RnVRKBtfVhIjgw0JDrsynTqOk+vfpFM5T/qWBCTumwoHMzCu
	 C1qhmOQJCA5kejWSB1GLrkd6mETLJjhyJIFEESyQgk2pGqcnM1WehLsiTc+52zf1a5
	 uFI5wBhrWP5E7YIge5fdVmfvJfAeijTX1ViMxHE/y8RQlKOYZV9YP0+0pQHeZrOj5Y
	 C8KpqyRrwcKAVOZvzIez2Fcok9+IMl7TjrfMWFxlS/mriFkSTGxUuhfJEfA942n+jr
	 I2q2zENcOHUpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D28660ADB;
	Fri, 11 Dec 2026 13:38:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AAD09325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:38:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8DC5240B41
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:38:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XOKHluUqvGc6 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4EDFF40B44
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=h3s+PaqE
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4EDFF40B44
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:38:00 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so4259625e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996279; x=1797601079;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E8zwaKf4MhH8pwIJc8frjZu6SFt8RJ6frkGLzrtQJyI=;
 b=h3s+PaqE4/uaeCY8yd8hp4ZzWPPHGVAmUzIq02qB40eEeHv0F4BXgfmLIl2jqR/wHx
 lzIzeUaUVNQkERyXEDpwP2MG9VXB1h384ELnuCTXLppcYE89hMY6AAlN2r7LClKYXARu
 /ELua2otSI6+OA+/hrjR+Mv1D9h5aUbdtT1vnQrglKRS1LpmqtM5onzkvbpI8kXAc89r
 ofm3k//UuBzx0XIPTCC0+s/Jm4+FwuwJK6pBbMiCLQo5pmsVP8SbPwqjMpE4R1QJIkLf
 hUkWvRqViBtdqvRRaXZcOWLM65E+WQThUuvQ+QxIXcqaMDBgk81d1ChZgR7gnMySOXc2
 /IZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996279; x=1797601079;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E8zwaKf4MhH8pwIJc8frjZu6SFt8RJ6frkGLzrtQJyI=;
 b=p2SEjYSoj4rxOQwsU6iCSxTrGaafPFegN6p3soYtsxNM9bUigtIblOD8DvZiV3kN3L
 Ku72fA8Cnkwh9kcobRzJPxhDLehNbd9S4omUpN7ZK8Q3j3sAl1QkpRiRMiM8rONTcfiJ
 FQZeJh0PastQuqT4yh5sMe7+s+/MxS/BpkBczvF/wIUcSYjBj0nZks9L4RKKLGSL4bFo
 JK3s68kmHF/FG9sD+X9IkA5kb283xwSQPSWD4AtZNuJXqkeFSX4wujcoCd+L+IlCRsc6
 BPxbrFp0sHKTqEoyruEiSJdHCjO/d4rb59N8HP/GBLNohm1a5/jpYQo1h3xxi+geZRnU
 H9/w==
X-Forwarded-Encrypted: i=1;
 AL+hErHODLwPQXJbjtVFZGxTrBemkWET5O2CJ+HfkVJ0VfMEdR40lcLUg0nupQ+Aph65GKQtCfjGnLo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/3FZnlOeZSD3xKxo0sdB9r54HW7xUu6/+vfircIW2rEb9ck+BV
 qABUnuKxi9taIPDFQFKBR63qX5vsPpKAB9ZfjKCOpIzKClEDRru0ctdu4KSfLDnAKwg=
X-Gm-Gg: AZFdTZcpxbPdnTI8IX8BHoju7Lh02U3ZOGxqsfh4AOB/9uquSxIZaMoDQFgagAdPaAI
 WfJni9x0RVvAFFholTfZMxNlUtXYCHRa3NwHfBbJwRa54fgm/wRfU/tCj2Z3hG/+MG3vkGnNQg0
 KAia6qp1GOGfsGtOQv6td12+c/RQiJsUAdFivtlTbil2yyhsx8XFe0772zYUqrHn+QcCaCjYA0f
 Ixg2h1FwkGfktRLGwC4HxWRzF1C9B49E6tVr4jdzY195m/be2pXky0zNST6SkMuPizirxpoAEM0
 g1dpL8gZNOTZPB/dfW3OMibk6LYybW2n87YTax2ZugcEHfMxXyyEJsFtwdnp7z/QhYaxi8hU48Q
 076gom4e01L2pH1iuFicNji7J3KI1KtZMvjctF0ekV3zrKlKmjQpgBa41CNt9kg0szuMEaIdmXy
 XTLT87CEHJ+9TxI9qUJnKvFubcWJi4b640JlY+MqXgCMPgvZ4DpaHN0LE9u76LExBrwlDXo8s7N
 J8Yhua+bXn0ozkvrvChfllQqi/Vonwv7ToDRWYHtza+QMImZRKF0VTxyrV50fHb1bnCFUXv37wZ
 CaGSu9E4puE1eiH234N8t9sVHVPV7E2AZQAMHkg8+dejW3zWKlnx7XgDszc8DGXyH/MkVy8VNi0
 5wbvJmqKAZnVHgkkhRGCYVa6HcN3v431+AQt/DKlF3uM4kc79YNw0LqgAImVEDYfCMCipjsMNeS
 jYFvHlKXukHCfRMaercCaJ3U0=
X-Received: by 2002:a05:600c:4f95:b0:4bc:78e:3a81 with SMTP id
 5b1f17b1804b1-4bc2c80de06mr30722345e9.3.1796996278600; 
 Fri, 11 Dec 2026 05:37:58 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:58 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 15/15] arch: arm: add Microchip LAN969x support
Date: Fri, 11 Dec 2026 14:36:33 +0100
Message-ID: <20261211133730.975206-16-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Cortex-A53 based LAN969x switch SoC and the
EV23X71A reference board. Enable the Microchip switch SoC architecture
now that it has a build target.

Imply OF_UPSTREAM to use the upstream device tree by default.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Make ARCH_MICROCHIPSW selectable now that there is a LAN969x target.
- Use the upstream SoC and board device trees. Keep the missing
  SDMMC nodes and the U-Boot board settings in the local includes.
- Fill gd->dram[] using the current DRAM bank interface.
- Enable lwIP, SGPIO and the GPIO I2C mux in the EV23X71A defconfig.
- Enable PHY_SMSC for the upstream LAN8841 driver.

 arch/arm/Kconfig                             |   5 +-
 arch/arm/Makefile                            |   1 +
 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi    |  44 ++++++
 arch/arm/dts/lan969x-u-boot.dtsi             |  98 +++++++++++++
 arch/arm/mach-microchipsw/Kconfig            |  32 +++++
 arch/arm/mach-microchipsw/Makefile           |   3 +
 arch/arm/mach-microchipsw/include/mach/soc.h |  29 ++++
 arch/arm/mach-microchipsw/lan969x/Makefile   |   3 +
 arch/arm/mach-microchipsw/lan969x/soc.c      | 136 +++++++++++++++++++
 board/microchip/lan969x/Makefile             |   3 +
 board/microchip/lan969x/lan969x.c            | 115 ++++++++++++++++
 configs/microchip_ev23x71a_defconfig         |  83 +++++++++++
 include/configs/lan969x.h                    |  36 +++++
 13 files changed, 586 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
 create mode 100644 arch/arm/dts/lan969x-u-boot.dtsi
 create mode 100644 arch/arm/mach-microchipsw/Kconfig
 create mode 100644 arch/arm/mach-microchipsw/Makefile
 create mode 100644 arch/arm/mach-microchipsw/include/mach/soc.h
 create mode 100644 arch/arm/mach-microchipsw/lan969x/Makefile
 create mode 100644 arch/arm/mach-microchipsw/lan969x/soc.c
 create mode 100644 board/microchip/lan969x/Makefile
 create mode 100644 board/microchip/lan969x/lan969x.c
 create mode 100644 configs/microchip_ev23x71a_defconfig
 create mode 100644 include/configs/lan969x.h

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index b54e145ec2c..f0855063e1e 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -885,12 +885,11 @@ config ARCH_MEDIATEK
 
 config ARCH_MICROCHIPSW
 	bool "Microchip switch SoCs"
-	depends on n
 	select DM
 	select OF_CONTROL
 	imply CMD_DM
 	help
-	  Support for Microchip switch SoCs.
+	  Support for Microchip switch focused SoC-s.
 
 config ARCH_MMP
 	bool "Marvell MMP"
@@ -2480,6 +2479,8 @@ source "arch/arm/mach-nexell/Kconfig"
 
 source "arch/arm/mach-npcm/Kconfig"
 
+source "arch/arm/mach-microchipsw/Kconfig"
+
 source "board/armltd/total_compute/Kconfig"
 source "board/armltd/corstone1000/Kconfig"
 source "board/bosch/shc/Kconfig"
diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index de975fc9368..b5439c64f89 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -72,6 +72,7 @@ machine-$(CONFIG_ARCH_KIRKWOOD)		+= kirkwood
 machine-$(CONFIG_ARCH_LPC32XX)		+= lpc32xx
 machine-$(CONFIG_ARCH_MEDIATEK)		+= mediatek
 machine-$(CONFIG_ARCH_MESON)		+= meson
+machine-$(CONFIG_ARCH_MICROCHIPSW)	+= microchipsw
 machine-$(CONFIG_ARCH_MMP)		+= mmp
 machine-$(CONFIG_ARCH_MVEBU)		+= mvebu
 machine-$(CONFIG_ARCH_NEXELL)		+= nexell
diff --git a/arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi b/arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
new file mode 100644
index 00000000000..a4e849fc6de
--- /dev/null
+++ b/arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
@@ -0,0 +1,44 @@
+
+#include "lan969x-u-boot.dtsi"
+#include <dt-bindings/mscc/sparx5_data.h>
+
+&switch {
+	/delete-node/ ethernet-ports;
+
+	ethernet-ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port29: port@29 {
+			reg = <29>;
+			phy-handle = <&phy3>;
+			phy-mode = "rgmii-rxid";
+			phys = <IF_RGMII>;
+		};
+	};
+};
+
+&qspi0 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <100000000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+	};
+};
+
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	disable-wp;
+	status = "okay";
+};
diff --git a/arch/arm/dts/lan969x-u-boot.dtsi b/arch/arm/dts/lan969x-u-boot.dtsi
new file mode 100644
index 00000000000..a8cfda6de10
--- /dev/null
+++ b/arch/arm/dts/lan969x-u-boot.dtsi
@@ -0,0 +1,98 @@
+
+&switch {
+	/delete-property/ reg;
+	/delete-property/ reg-names;
+
+	reg = <0xe2900000 0x100000>, // ANA_AC
+	      <0xe2400000 0x100000>, // ANA_CL
+	      <0xe2800000 0x100000>, // ANA_L2
+	      <0xe2480000 0x100000>, // ANA_L3
+	      <0xe3200000 0x10000>,  // ASM
+	      <0xe2060000 0x10000>,  // LRN
+	      <0xe20b0000 0x10000>,  // QFWD
+	      <0xe2030000 0x20000>,  // DEVCPU_QS
+	      <0xe20a0000 0x10000>,  // QSYS
+	      <0xe2600000 0x80000>,  // REW
+	      <0xe2a00000 0x80000>,  // VOP
+	      <0xe30ec000 0x80000>,  // DSM
+	      <0xe22c0000 0x80000>,  // EACL
+	      <0xe2080000 0x80000>,  // VCAP_SUPER
+	      <0xe2580000 0x80000>,  // HSCH
+	      <0xe30f0000 0x10000>,  // PORT_CONF
+	      <0xe20c0000 0x10000>,  // XQS
+	      <0xe3408000 0x10000>,  // HSIO
+	      <0xe2010000 0x10000>,  // GCB
+	      <0xe00c0000 0x10000>,  // CPU
+	      <0xe2040000 0x10000>,  // PTP
+	      <0xe3004000 0x4000>,   // DEV2G5_0
+	      <0xe3010000 0x4000>,   // DEV2G5_1
+	      <0xe3014000 0x4000>,   // DEV2G5_2
+	      <0xe3018000 0x4000>,   // DEV2G5_3
+	      <0xe301c000 0x4000>,   // DEV2G5_4
+	      <0xe3028000 0x4000>,   // DEV2G5_5
+	      <0xe302c000 0x4000>,   // DEV2G5_6
+	      <0xe3030000 0x4000>,   // DEV2G5_7
+	      <0xe3034000 0x4000>,   // DEV2G5_8
+	      <0xe3040000 0x4000>,   // DEV2G5_9
+	      <0xe304c000 0x4000>,   // DEV2G5_10
+	      <0xe3050000 0x4000>,   // DEV2G5_11
+	      <0xe3054000 0x4000>,   // DEV2G5_12
+	      <0xe3060000 0x4000>,   // DEV2G5_13
+	      <0xe306c000 0x4000>,   // DEV2G5_14
+	      <0xe3070000 0x4000>,   // DEV2G5_15
+	      <0xe3074000 0x4000>,   // DEV2G5_16
+	      <0xe3080000 0x4000>,   // DEV2G5_17
+	      <0xe308c000 0x4000>,   // DEV2G5_18
+	      <0xe3090000 0x4000>,   // DEV2G5_19
+	      <0xe3094000 0x4000>,   // DEV2G5_20
+	      <0xe30a0000 0x4000>,   // DEV2G5_21
+	      <0xe30ac000 0x4000>,   // DEV2G5_22
+	      <0xe30b0000 0x4000>,   // DEV2G5_23
+	      <0xe30b4000 0x4000>,   // DEV2G5_24
+	      <0xe30c0000 0x4000>,   // DEV2G5_25
+	      <0xe30cc000 0x4000>,   // DEV2G5_26
+	      <0xe30d8000 0x4000>,   // DEV2G5_27
+	      <0xe30e4000 0x4000>,   // DEV2G5_28 (RGMII)
+	      <0xe30e8000 0x4000>,   // DEV2G5_29 (RGMII)
+	      <0xe3410000 0x150000>; // SERDES
+	reg-names =
+	      "ana_ac", "ana_cl", "ana_l2", "ana_l3",
+	      "asm", "lrn", "qfwd", "qs",
+	      "qsys", "rew", "vop", "dsm",
+	      "eacl", "vcap_super", "hsch", "port_conf", "xqs",
+	      "hsio", "gcb", "cpu", "ptp",
+	      "port0", "port1", "port2", "port3",
+	      "port4", "port5", "port6", "port7", "port8",
+	      "port9", "port10", "port11", "port12", "port13",
+	      "port14", "port15", "port16", "port17", "port18",
+	      "port19", "port20", "port21", "port22", "port23",
+	      "port24", "port25", "port26", "port27", "port28",
+	      "port29";
+	clocks = <&fabric_clk>;
+};
+
+&axi {
+	sdmmc0: mmc@e0830000 {
+		compatible = "microchip,lan9691-sdhci",
+			     "microchip,sam9x60-sdhci";
+		reg = <0xe0830000 0x300>;
+		interrupts = <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC0>;
+		clock-names = "hclock", "multclk";
+		assigned-clocks = <&clks GCK_ID_SDMMC0>;
+		assigned-clock-rates = <100000000>;
+		status = "disabled";
+	};
+
+	sdmmc1: mmc@e0838000 {
+		compatible = "microchip,lan9691-sdhci",
+			     "microchip,sam9x60-sdhci";
+		reg = <0xe0838000 0x300>;
+		interrupts = <GIC_SPI 50 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC1>;
+		clock-names = "hclock", "multclk";
+		assigned-clocks = <&clks GCK_ID_SDMMC1>;
+		assigned-clock-rates = <50000000>;
+		status = "disabled";
+	};
+};
diff --git a/arch/arm/mach-microchipsw/Kconfig b/arch/arm/mach-microchipsw/Kconfig
new file mode 100644
index 00000000000..815a0368f40
--- /dev/null
+++ b/arch/arm/mach-microchipsw/Kconfig
@@ -0,0 +1,32 @@
+if ARCH_MICROCHIPSW
+
+config SYS_SOC
+	default "microchipsw"
+
+config SYS_VENDOR
+	default "microchip"
+
+choice
+	prompt "Microchip switch SoC select"
+
+config TARGET_LAN969X
+	bool "Microchip LAN969x SoC"
+	select ARM64
+	select ARCH_SUPPORT_TFABOOT
+	select DM_SERIAL
+	select DM_GPIO
+	imply OF_UPSTREAM
+	help
+	  Support for Microchip LAN969X reference board platform.
+
+endchoice
+
+config SYS_BOARD
+	string "Board name"
+	default "lan969x" if TARGET_LAN969X
+	default ""
+
+config SYS_CONFIG_NAME
+	default "lan969x" if TARGET_LAN969X
+
+endif
diff --git a/arch/arm/mach-microchipsw/Makefile b/arch/arm/mach-microchipsw/Makefile
new file mode 100644
index 00000000000..39eca321705
--- /dev/null
+++ b/arch/arm/mach-microchipsw/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-$(CONFIG_TARGET_LAN969X) += lan969x/
diff --git a/arch/arm/mach-microchipsw/include/mach/soc.h b/arch/arm/mach-microchipsw/include/mach/soc.h
new file mode 100644
index 00000000000..cd1d61ff121
--- /dev/null
+++ b/arch/arm/mach-microchipsw/include/mach/soc.h
@@ -0,0 +1,29 @@
+/*
+ * Copyright (C) 2023 Microchip Technology Inc. and its subsidiaries.
+ *
+ * SPDX-License-Identifier: BSD-3-Clause
+ */
+
+#ifndef _MICROCHIPSW_SOC_H_
+#define _MICROCHIPSW_SOC_H_
+
+#if defined(CONFIG_TARGET_LAN969X)
+#include <asm/types.h>
+
+typedef enum {
+	BOOT_SOURCE_EMMC = 0,
+	BOOT_SOURCE_QSPI,
+	BOOT_SOURCE_SDMMC,
+	BOOT_SOURCE_NONE
+} boot_source_type_t;
+
+phys_size_t tfa_get_dram_size(void);
+
+boot_source_type_t tfa_get_boot_source(void);
+
+int tfa_get_board_number(void);
+
+phys_size_t tfa_get_sram_info(int ix, phys_addr_t *start);
+
+#endif /* CONFIG_TARGET_LAN969X */
+#endif /* _LAN969X_SOC_H_ */
diff --git a/arch/arm/mach-microchipsw/lan969x/Makefile b/arch/arm/mach-microchipsw/lan969x/Makefile
new file mode 100644
index 00000000000..efa5153a3b7
--- /dev/null
+++ b/arch/arm/mach-microchipsw/lan969x/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y = soc.o
diff --git a/arch/arm/mach-microchipsw/lan969x/soc.c b/arch/arm/mach-microchipsw/lan969x/soc.c
new file mode 100644
index 00000000000..d094b52f888
--- /dev/null
+++ b/arch/arm/mach-microchipsw/lan969x/soc.c
@@ -0,0 +1,136 @@
+#include <asm/io.h>
+#include <dm/uclass.h>
+#include <linux/arm-smccc.h>
+#include <linux/bitfield.h>
+
+#include <asm/arch/soc.h>
+
+#define CPU_RESET_PROT_STAT	0xe00c0088
+#define SYS_RST_PROT_VCORE_M	BIT(5)
+
+#define GCB_CHIP_ID		0xe2010000
+#define PART_ID_M		GENMASK(27, 12)
+
+#define GCB_SOFT_RST		0xe201000c
+#define CHIP_SOFT_RST_M		BIT(0)
+
+#define SIP_SVC_UID		0x8200ff01
+#define SIP_SVC_VERSION		0x8200ff02
+#define SIP_SVC_GET_BOOTSRC	0x8200ff09
+#define SIP_SVC_GET_DDR_SIZE	0x8200ff0a
+#define SIP_SVC_GET_BOARD_NO	0x8200ff0b
+#define SIP_SVC_SRAM_INFO	0x8200ff0d
+
+enum lan969x_part_id {
+	LAN9691VAO = 0x9691,  /* lan969x-40-VAO */
+	LAN9692VAO = 0x9692,  /* lan969x-65-VAO */
+	LAN9693VAO = 0x9693,  /* lan969x-100-VAO */
+	LAN9694	   = 0x9694,  /* lan969x-40 */
+	LAN9694TSN = 0x9695,  /* lan969x-40-TSN */
+	LAN9694RED = 0x969A,  /* lan969x-40-RED */
+	LAN9696    = 0x9696,  /* lan969x-60 */
+	LAN9696TSN = 0x9697,  /* lan969x-60-TSN */
+	LAN9696RED = 0x969B,  /* lan969x-60-RED */
+	LAN9698    = 0x9698,  /* lan969x-100 */
+	LAN9698TSN = 0x9699,  /* lan969x-100-TSN */
+	LAN9698RED = 0x969C,  /* lan969x-100-RED */
+};
+
+boot_source_type_t tfa_get_boot_source(void)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_GET_BOOTSRC, -1, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0)
+		return BOOT_SOURCE_NONE;
+
+	return (boot_source_type_t) res.a1;
+}
+
+phys_size_t tfa_get_dram_size(void)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_GET_DDR_SIZE, -1, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0)
+		return 0;
+
+	return res.a1;
+}
+
+int tfa_get_board_number(void)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_GET_BOARD_NO, -1, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0)
+		return 0;
+
+	return res.a1;
+}
+
+phys_size_t tfa_get_sram_info(int ix, phys_addr_t *start)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(SIP_SVC_VERSION, 0, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0 == 0 && res.a1 <= 1) {
+		/* SRAM info supported > 0.1 */
+		return 0;
+	}
+
+	arm_smccc_smc(SIP_SVC_SRAM_INFO, ix, 0, 0, 0, 0, 0, 0, &res);
+	if (res.a0) {
+		/* No SRAM segment 'ix' */
+		return 0;
+	}
+
+	/* Have SRAM segment */
+	*start = res.a1;
+	return res.a2;
+}
+
+__weak void reset_cpu(void)
+{
+	clrbits_le32(CPU_RESET_PROT_STAT, SYS_RST_PROT_VCORE_M);
+	setbits_le32(GCB_SOFT_RST, CHIP_SOFT_RST_M);
+}
+
+static char *part_id_string(u32 chip_id_reg)
+{
+	switch (FIELD_GET(PART_ID_M, chip_id_reg)) {
+	case LAN9691VAO:
+		return "LAN9691VAO";
+	case LAN9692VAO:
+		return "LAN9692VAO";
+	case LAN9693VAO:
+		return "LAN9693VAO";
+	case LAN9694:
+		return "LAN9694";
+	case LAN9694TSN:
+		return "LAN9694TSN";
+	case LAN9694RED:
+		return "LAN9694RED";
+	case LAN9696:
+		return "LAN9696";
+	case LAN9696TSN:
+		return "LAN9696TSN";
+	case LAN9696RED:
+		return "LAN9696RED";
+	case LAN9698:
+		return "LAN9698";
+	case LAN9698TSN:
+		return "LAN9698TSN";
+	case LAN9698RED:
+		return "LAN9698RED";
+	default:
+		return "Unknown ID";
+	}
+}
+
+int print_cpuinfo(void)
+{
+	printf("CPU:   %s\n", part_id_string(readl(GCB_CHIP_ID)));
+
+	return 0;
+}
diff --git a/board/microchip/lan969x/Makefile b/board/microchip/lan969x/Makefile
new file mode 100644
index 00000000000..97e3de097b4
--- /dev/null
+++ b/board/microchip/lan969x/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y	:= lan969x.o
diff --git a/board/microchip/lan969x/lan969x.c b/board/microchip/lan969x/lan969x.c
new file mode 100644
index 00000000000..173c85f8926
--- /dev/null
+++ b/board/microchip/lan969x/lan969x.c
@@ -0,0 +1,115 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2022 Microchip Technology Inc. and its subsidiaries.
+ */
+
+#include <asm/io.h>
+#include <asm/armv8/cpu.h>
+#include <asm/armv8/mmu.h>
+#include <dm/uclass.h>
+#include <dm/uclass-internal.h>
+#include <linux/sizes.h>
+#include <asm/global_data.h>
+#include <env.h>
+#include <env_internal.h>
+
+#include <asm/arch/soc.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+static struct mm_region fa_mem_map[] = {
+	{
+		.virt = PHYS_SDRAM_1,
+		.phys = PHYS_SDRAM_1,
+		.size = PHYS_SDRAM_1_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+			 PTE_BLOCK_INNER_SHARE
+	}, {
+		.virt = LAN969X_SRAM_BASE,
+		.phys = LAN969X_SRAM_BASE,
+		.size = LAN969X_SRAM_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+			 PTE_BLOCK_INNER_SHARE
+	}, {
+		.virt = LAN969X_QSPI0_MMAP,
+		.phys = LAN969X_QSPI0_MMAP,
+		.size = LAN969X_QSPI0_RANGE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		.virt = LAN969X_DEV_BASE,
+		.phys = LAN969X_DEV_BASE,
+		.size = LAN969X_DEV_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		.virt = LAN969X_USB_BASE,
+		.phys = LAN969X_USB_BASE,
+		.size = LAN969X_USB_SIZE,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		/* List terminator */
+		0,
+	}
+};
+struct mm_region *mem_map = fa_mem_map;
+
+int dram_init(void)
+{
+	gd->ram_size = tfa_get_dram_size();
+
+	/* Fall-back to compile-time default */
+	if (!gd->ram_size)
+		gd->ram_size = LAN969X_DDR_SIZE_DEF;
+
+	return 0;
+}
+
+static void add_memory_bank(int bankno, phys_addr_t start, phys_size_t size)
+{
+	gd->dram[bankno].start = start;
+	gd->dram[bankno].size = size;
+}
+
+int dram_init_banksize(void)
+{
+	int bankno = 0;
+	phys_addr_t start;
+	phys_size_t size;
+
+	/* Add DDR */
+	add_memory_bank(bankno++, PHYS_SDRAM_1, gd->ram_size);
+
+	/* First the lower half of SRAM */
+	size = tfa_get_sram_info(0, &start);
+	if (size) {
+		add_memory_bank(bankno++, start, size);
+	}
+
+	/* Upper half of SRAM has 1st 128K reserved for BL31 */
+	size = tfa_get_sram_info(1, &start);
+	if (size) {
+		add_memory_bank(bankno++, start, size);
+	}
+
+	return 0;
+}
+
+int arch_cpu_init(void)
+{
+	return 0;
+}
+
+int mach_cpu_init(void)
+{
+	return 0;
+}
+
+int board_init(void)
+{
+	return 0;
+}
diff --git a/configs/microchip_ev23x71a_defconfig b/configs/microchip_ev23x71a_defconfig
new file mode 100644
index 00000000000..9dbb62a1dad
--- /dev/null
+++ b/configs/microchip_ev23x71a_defconfig
@@ -0,0 +1,83 @@
+CONFIG_ARM=y
+CONFIG_POSITION_INDEPENDENT=y
+# CONFIG_ARM64_SUPPORT_AARCH32 is not set
+CONFIG_ARCH_MICROCHIPSW=y
+CONFIG_TFABOOT=y
+CONFIG_NR_DRAM_BANKS=3
+CONFIG_ENV_OFFSET=0x0
+CONFIG_DEFAULT_DEVICE_TREE="microchip/lan9696-ev23x71a"
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x64000000
+CONFIG_DEBUG_UART_BASE=0xe0040200
+CONFIG_DEBUG_UART_CLOCK=250000000
+CONFIG_DEBUG_UART=y
+# CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_FIT_VERBOSE=y
+# CONFIG_LEGACY_IMAGE_FORMAT is not set
+CONFIG_HUSH_PARSER=y
+# CONFIG_HUSH_OLD_PARSER is not set
+CONFIG_HUSH_MODERN_PARSER=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_MTD=y
+CONFIG_CMD_PART=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_WDT=y
+# CONFIG_BOOTP_DNS2 is not set
+CONFIG_CMD_DHCP=y
+CONFIG_CMD_DNS=y
+CONFIG_CMD_MII=y
+CONFIG_CMD_PING=y
+CONFIG_CMD_WGET=y
+CONFIG_EFI_PARTITION=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_MMC_USE_SW_PARTITION=y
+CONFIG_ENV_MMC_SW_PARTITION="Env"
+CONFIG_NET_LWIP=y
+CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_MICROCHIP_SGPIO=y
+CONFIG_CLK=y
+CONFIG_CLK_LAN966X=y
+CONFIG_DM_I2C=y
+CONFIG_SYS_I2C_AT91=y
+CONFIG_I2C_MUX=y
+CONFIG_I2C_MUX_GPIO=y
+# CONFIG_INPUT is not set
+CONFIG_LED=y
+CONFIG_LED_GPIO=y
+CONFIG_MISC=y
+CONFIG_MICROCHIP_FLEXCOM=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_ATMEL=y
+CONFIG_MTD=y
+CONFIG_DM_MTD=y
+CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_SFDP_SUPPORT=y
+CONFIG_SPI_FLASH_SST=y
+CONFIG_SPI_FLASH_MTD=y
+CONFIG_DM_MDIO=y
+CONFIG_PHY_GIGE=y
+CONFIG_MSCC_LAN969X_SWITCH=y
+CONFIG_MDIO_MSCC_MIIM=y
+CONFIG_PHY_SMSC=y
+CONFIG_PINCTRL=y
+CONFIG_PINCTRL_LAN969X=y
+CONFIG_SERIAL_SEARCH_ALL=y
+CONFIG_DEBUG_UART_ANNOUNCE=y
+CONFIG_DEBUG_UART_SKIP_INIT=y
+CONFIG_ATMEL_USART=y
+CONFIG_SPI=y
+CONFIG_DM_SPI=y
+CONFIG_ATMEL_QSPI=y
+CONFIG_SYSRESET=y
+CONFIG_SYSRESET_GPIO=y
+CONFIG_USB=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_DWC3=y
+CONFIG_USB_DWC3_GENERIC=y
+CONFIG_DESIGNWARE_WATCHDOG=y
+CONFIG_WDT=y
+CONFIG_REGEX=y
diff --git a/include/configs/lan969x.h b/include/configs/lan969x.h
new file mode 100644
index 00000000000..3164b1b3da2
--- /dev/null
+++ b/include/configs/lan969x.h
@@ -0,0 +1,36 @@
+/*
+ * Copyright (C) 2022 Microchip Technology Inc. and its subsidiaries.
+ *
+ * SPDX-License-Identifier: BSD-3-Clause
+ */
+
+#ifndef __LAN969X_CONFIG_H
+#define __LAN969X_CONFIG_H
+
+#include <linux/sizes.h>
+
+/* LAN969X defines */
+#define LAN969X_QSPI0_MMAP      UL(0x20000000)
+#define LAN969X_QSPI0_RANGE     SZ_256M
+#define LAN969X_SRAM_BASE       UL(0x00100000)
+#define LAN969X_SRAM_SIZE       SZ_2M
+#define LAN969X_DDR_BASE        UL(0x60000000)
+#define LAN969X_DDR_SIZE_DEF    (SZ_1G - (SZ_1G / 8)) /* ECC enabled cost 1/8th capacity */
+#define LAN969X_DDR_SIZE_MAX    SZ_2G
+
+#define LAN969X_DEV_BASE	UL(0xE0000000)
+#define LAN969X_DEV_SIZE	UL(0x10000000)
+
+#define LAN969X_USB_BASE	0x300000
+#define LAN969X_USB_SIZE	0x80000
+
+#define PHYS_SDRAM_1		LAN969X_DDR_BASE
+#define PHYS_SDRAM_1_SIZE	LAN969X_DDR_SIZE_MAX /* Used for MMU table - only */
+
+#define CFG_SYS_SDRAM_BASE      LAN969X_DDR_BASE
+#define CFG_SYS_INIT_RAM_ADDR	(LAN969X_DDR_BASE + SZ_64M)
+#define CFG_SYS_INIT_RAM_SIZE	SZ_32K
+
+#define CFG_SYS_BOOTMAPSZ	SZ_64M	/* Initial map for Linux*/
+
+#endif	/* __LAN969X_CONFIG_H */
-- 
2.56.1

