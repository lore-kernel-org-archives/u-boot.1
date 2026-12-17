Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F245F606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rhxkSBXV;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=TeiuNqIi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF607411D8;
	Thu, 17 Dec 2026 13:34:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qfAF3eQV4vVP; Thu, 17 Dec 2026 13:34:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5C5741177
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514469;
	b=pEQDlC/sA5upktTdHVioyxiZOQPU9ECHvfLfOFoRUfPNj1xQ9Qfwk1htAD3RqIQXaSIg
	 0EG3BoAJNwNbZZj1PRJG+R31B81pu2NTHgDhTeD/xqDtR2n7JN6TtC+uDrZzsb433SxmB
	 kwktBjfq09qASlbkiOAuuw60b8JUEe/8LOmmQjSjA2VA2mccXigx7AcKUBfVbzO0B4pQg
	 gJewHZPYcaC36Ci+yxWxAMjkQ82o7M7IGeIQvcWQgQz4jowSoaKezcTgDPtsOAm4GY1RA
	 1HGtZ1V9QcgfsTqWpn2ZGTWGzx3isIjVukM+sgVbBU3jlLq9oBqqWshO4jVNp9ImVJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514469;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wqoBQDQgTmf5bKZL5diNuahczJh1zqnoZJNtaAgemmM=;
	b=JyhS4GYXS91MjI7NRIdZSlqBePCxbZX10Pkg9SOiuSWv14KBFxtdZcCC4H+QrHx4RGvW
	 xtQEWt+R3R9KQZs46rBKlft9e+A4Ghd+xHNZYtos0pkvD/hQfAxQaf2ToDRouoDTCGsH7
	 0nlxV1hGznhcbv01TCb64rQDN+t1TLBrfJ2GPVF3Fhhp/Y74i7yyVscgkKTS757FXn8h/
	 Aho9BpthBd2iNy5WGeY3qYZNzrpWv7lTfiN3kRWnRVUJVb5vGmN3FfRnVABkDt5VL4Nqc
	 3shaXTlm+7t4dXxUWAw7lQOhSR5OuC+Qeili3X5tAQFYxiB+wV8G5wNBbSNj0RMVxhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514469;
	bh=wqoBQDQgTmf5bKZL5diNuahczJh1zqnoZJNtaAgemmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rhxkSBXVGRgRvLGa3f0+jpTqzExdIYT5renlieJQwJ6hEs2qtMV5bqyEFyTxpekkV
	 kf67kSkTcMEvOyT6vs+zas0Yn/2iRd26T3iZ79arq3a4skLKxsY5RB5Mm6ZYFQKlRY
	 +AWyfQmAXQhlZkAWT2HAimoH7FbtKUY0PaSEbOL/45hl6mdgBZl6kB4u7PO3dbZKqP
	 mcW8Wo4h9vjMuGrDbNqocmtwZiUvPBfbecGLrDpPkpOPkKZG5hWujBWSLrL5DMTKgZ
	 jOKA0RVRUREJAEHWjyjuFF8VOuJxplWLN02kZJmYIpL6y8jUblbHacUTDi0vS+kLPt
	 +FkHLhjMbi+yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5C5741177;
	Thu, 17 Dec 2026 13:34:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28B27E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0EECC406C5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PsjKhC_MxmG8 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:01:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9127940111
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com
 header.a=rsa-sha256 header.s=mxsw2412 header.b=TeiuNqIi
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9127940111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476406;
 bh=wqoBQDQgTmf5bKZL5diNuahczJh1zqnoZJNtaAgemmM=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=TeiuNqIiE3xk03NXVKsEg6cw9eRMCSX8FLarIEk9zbHSsGuM9lcatA+WxC3OUkvkQ
 QNCVBBYR6pAbuW8UZwdxJavveJUsSrR5oH/LJkP9YPQmk6cc5HJXwawzvSrbRE1Spd
 LFxJki0ZfxoGBH1veY4TK4WTUD+n6Wc7XGH11mAg=
X-QQ-mid: esmtpsz19t1797476399t5206cbf2
X-QQ-Originating-IP: ik2GQuPIjCqoIUaGL1UfUzVWINk6e6Ns3aBhWFNf6Hw=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:57 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10047258639232573247
EX-QQ-RecipientCnt: 19
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 Dave Klotz <DaveWK225@protonmail.com>, Inochi Amaoto <inochiama@gmail.com>,
 Jennifer Berringer <jberring@redhat.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH 7/8] riscv: dts: spacemit: k3: Add PCIe controller and board
 nodes
Date: Thu, 17 Dec 2026 10:59:36 +0800
Message-ID: <E999D9D2A36A7986+20261217025937.2239726-7-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: OKgraWJYmkAvFlbpdQE1hPSwyz2IdpDhOPmcITkBId2pjhIT0J11KhFl
 xZndPeVo+pFCeaCa4BjTqpHNWyI/rmv1fRn3pPS4rXGkCs/kpT25G0BNBWr6Ivj5/fSXP9w
 HqHH34uR0R3vh6RtvDrecFEaqA9kIjPnuQP/BCCY2O0G7xfbIpzYbekIwINIm9YNooaVnkB
 n/cAJ1GrGShY7sPlfDRvoJXDpLm6AkErVfc8AK9vFa838YuzI4jt6eqdTek3O1CWthIDJjn
 I6rZwigSW7UOox87omSn0lL8btN0nVVWvKOCFqMHviHaQnYk7nSl9B5nNLSUZc/qi33n+KQ
 NoOMMaWyStorFd59aFxhhn0UBz6BVuIQJ2A8T1ptWL3/S+Q+63a/swLsnm0KNmDX5JWxIyH
 jKu9enl7U90KJv0LOOw0LOtrjPnzjrgtDOZd0glPLakSHgtE0riH397XDMqsD9Hd9RraQLy
 evgOrSEeEe9vvBX+iCsV1lJ9CTv8TJ7vbXLsM6qvLAe+gpH8xbDweohPntvYs0opwsBjWIr
 h0kqiKSlAZbxe8VY00VqP46KwRXjyGcipO3Kl8+MAgbTzkLwRcXBKyMt5pFw+nONGylj4/b
 jlIKh5efzzFja2SKU6VJdOK4bHPDREKs3NlpkBUhI3TgVYYWHilbfiezUQokysUsU6SZExu
 am18K0iie2plo3Ng5NG3wZN6YhfcVrtd9ha9pZYPKPVCiQywrR3hq6kdPNXiYKEdOFxP4FF
 pxl3ogOiKhyvK3uxbh2Sh+UQPwDaSxJO89Zmctglf8Cpz2oNlyPzamfqX1jkrZKWyw/0yS4
 w4rlVT9GCd0KKLfeRKkZWvCrNh16+1IDs3AU4dz1pVO6p8qtQ0X1oExTMhtqwQulwLKdBkM
 x0YbaVP7DW3XEFl3JQ0WZzEqu6DeruwARqqp0TH8BT118Vno8NlMh1nbLNkSA72MAGvw8ky
 OSBQsaHF0hMbg92PJGE5tSRQghaMWrEMKAKjD7C/0rXocETVbQsyXF09MeVoOVCEbpMptEI
 hctd6dnmqQa0rrLRBUx23wbMJZ6crBo15lbksg5uQvyX4QNoFzeauTlrvmd5hEJzZAUOcSn
 rc4HjpA/pDDEStHHNHlbqU9O5h3vD+ItHzwfJ4vaG0Hd8ZDNhvof9haZZNOuyE5Gnd3kM44
 5f6LxWXjNx7aZmF7VnbL3rl0gQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:33:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adopt the SpacemiT K3 PCIe Root Complex nodes, pinctrl groups, and board
enablement for Pico-ITX and CoM260-IFX from the upstream Linux PCIe
series [1][2] until they land in dts/upstream/.

Place the shared SoC PCIe nodes in spacemit-k3-pcie-u-boot.dtsi and
include it from k3-pico-itx-u-boot.dtsi and k3-com260-ifx-u-boot.dtsi.
This avoids duplicating the SoC nodes across board files while working
around CONFIG_DEVICE_TREE_INCLUDES (spacemit-k3-u-boot.dtsi) being
appended after board *-u-boot.dtsi files. These temporary additions can
be removed cleanly once synced into dts/upstream/.

Tested on both SpacemiT K3 Pico-ITX and CoM260-IFX.

Link: https://lore.kernel.org/spacemit/20261125041523.242588-1-inochiama@gmail.com/ [1]
Link: https://lore.kernel.org/spacemit/20261209192408.2214327-1-jberring@redhat.com/ [2]
Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 MAINTAINERS                                 |   1 +
 arch/riscv/dts/k3-com260-ifx-u-boot.dtsi    |  54 ++++
 arch/riscv/dts/k3-pico-itx-u-boot.dtsi      |  40 +++
 arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi | 270 ++++++++++++++++++++
 board/spacemit/k3/MAINTAINERS               |   1 +
 5 files changed, 366 insertions(+)
 create mode 100644 arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 37ac1647042..eb2f76885da 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1557,6 +1557,7 @@ M:	Yixun Lan <dlan@kernel.org>
 S:	Maintained
 T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git
 F:	arch/riscv/dts/k1-*-u-boot.dtsi
+F:	arch/riscv/dts/k3-*-u-boot.dtsi
 F:	drivers/phy/spacemit/
 N:	spacemit
 K:	spacemit
diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
index cce42122a01..75817f0357e 100644
--- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
+++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
@@ -7,3 +7,57 @@
  * riscv: dts: spacemit: k3: use com260 8gb memory configuration
  */
 / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
+
+#include "spacemit-k3-pcie-u-boot.dtsi"
+
+/ {
+	reg_sys_3v3: regulator-sys-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "SYS_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+};
+
+&combophy {
+	spacemit,apmu = <&syscon_apmu 0x14>;
+	status = "okay";
+};
+
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie3_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie3_0_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 4 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie4_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie4_1_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 5 PHY_TYPE_PCIE>;
+	};
+};
diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
index 8995d5e137e..6cf75f2e7ca 100644
--- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
+++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
@@ -7,3 +7,43 @@
  * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
  */
 / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
+
+#include "spacemit-k3-pcie-u-boot.dtsi"
+
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_0_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_aux_vcc3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie2_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie2_0_cfg>;
+	num-lanes = <2>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_aux_vcc3v3>;
+		phys = <&combophy 2 PHY_TYPE_PCIE>,
+		       <&combophy 3 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie4_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie4_0_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_aux_vcc3v3>;
+		phys = <&combophy 5 PHY_TYPE_PCIE>;
+	};
+};
diff --git a/arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi
new file mode 100644
index 00000000000..a170b8fe76c
--- /dev/null
+++ b/arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi
@@ -0,0 +1,270 @@
+// SPDX-License-Identifier: GPL-2.0+ OR MIT
+/*
+ * Temporary SpacemiT K3 PCIe RC nodes and pinctrl groups matching upstream
+ * Linux K3 PCIe patches; drop once synced into dts/upstream/.
+ */
+
+&{/soc} {
+	pcie0_rc: pcie@80000000 {
+		compatible = "spacemit,k3-pcie";
+		reg = <0x0 0x80000000 0x0 0x00001000>,
+		      <0x0 0x80300000 0x0 0x00003f20>,
+		      <0x11 0x00000000 0x0 0x00010000>,
+		      <0x0 0x82900000 0x0 0x00001000>,
+		      <0x0 0x80100000 0x0 0x00001000>;
+		reg-names = "dbi", "atu", "config", "link", "dbi2";
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+		clocks = <&syscon_apmu CLK_APMU_PCIE_PORTA_DBI>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTA_MSTE>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTA_SLV>;
+		clock-names = "dbi", "mstr", "slv";
+		msi-parent = <&simsic>;
+		ranges = <0x01000000 0x00 0x00010000 0x11 0x00010000 0x0 0x00100000>,
+			 <0x02000000 0x0 0x00110000 0x11 0x00110000 0x0 0x7fef0000>,
+			 <0x43000000 0x18 0x00000000 0x18 0x00000000 0x1 0x00000000>;
+		resets = <&syscon_apmu RESET_APMU_PCIE_A_DBI>,
+			 <&syscon_apmu RESET_APMU_PCIE_A_MASTER>,
+			 <&syscon_apmu RESET_APMU_PCIE_A_SLAVE>;
+		reset-names = "dbi", "mstr", "slv";
+		max-link-speed = <3>;
+		linux,pci-domain = <0>;
+		spacemit,apmu = <&syscon_apmu 0x1f0>;
+		status = "disabled";
+
+		pcie0_port: pcie@0 {
+			device_type = "pci";
+			compatible = "pciclass,0604";
+			reg = <0x0 0x0 0x0 0x0 0x0>;
+			bus-range = <0x01 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			ranges;
+		};
+	};
+
+	pcie1_rc: pcie@80400000 {
+		compatible = "spacemit,k3-pcie";
+		reg = <0x0 0x80400000 0x0 0x00001000>,
+		      <0x0 0x80700000 0x0 0x00003f20>,
+		      <0x11 0x80000000 0x0 0x00010000>,
+		      <0x0 0x82c00000 0x0 0x00001000>,
+		      <0x0 0x80500000 0x0 0x00001000>;
+		reg-names = "dbi", "atu", "config", "link", "dbi2";
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+		clocks = <&syscon_apmu CLK_APMU_PCIE_PORTB_DBI>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTB_MSTE>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTB_SLV>;
+		clock-names = "dbi", "mstr", "slv";
+		msi-parent = <&simsic>;
+		ranges = <0x01000000 0x0 0x00010000 0x11 0x80010000 0x0 0x00100000>,
+			 <0x02000000 0x0 0x80110000 0x11 0x80110000 0x0 0x7fef0000>,
+			 <0x43000000 0x16 0x00000000 0x16 0x00000000 0x1 0x00000000>;
+		resets = <&syscon_apmu RESET_APMU_PCIE_B_DBI>,
+			 <&syscon_apmu RESET_APMU_PCIE_B_MASTER>,
+			 <&syscon_apmu RESET_APMU_PCIE_B_SLAVE>;
+		reset-names = "dbi", "mstr", "slv";
+		max-link-speed = <3>;
+		linux,pci-domain = <1>;
+		spacemit,apmu = <&syscon_apmu 0x1d0>;
+		status = "disabled";
+
+		pcie1_port: pcie@0 {
+			device_type = "pci";
+			compatible = "pciclass,0604";
+			reg = <0x0 0x0 0x0 0x0 0x0>;
+			bus-range = <0x01 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			ranges;
+		};
+	};
+
+	pcie2_rc: pcie@80800000 {
+		compatible = "spacemit,k3-pcie";
+		reg = <0x0 0x80800000 0x0 0x00001000>,
+		      <0x0 0x80b00000 0x0 0x00003f20>,
+		      <0x12 0x00000000 0x0 0x00010000>,
+		      <0x0 0x82d00000 0x0 0x00001000>,
+		      <0x0 0x80900000 0x0 0x00001000>;
+		reg-names = "dbi", "atu", "config", "link", "dbi2";
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+		clocks = <&syscon_apmu CLK_APMU_PCIE_PORTC_DBI>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTC_MSTE>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTC_SLV>;
+		clock-names = "dbi", "mstr", "slv";
+		msi-parent = <&simsic>;
+		ranges = <0x01000000 0x00 0x00000000 0x12 0x00010000 0x0 0x00100000>,
+			 <0x02000000 0x0 0x00110000 0x12 0x00110000 0x0 0x7fef0000>,
+			 <0x43000000 0x15 0x00000000 0x15 0x00000000 0x1 0x00000000>;
+		resets = <&syscon_apmu RESET_APMU_PCIE_C_DBI>,
+			 <&syscon_apmu RESET_APMU_PCIE_C_MASTER>,
+			 <&syscon_apmu RESET_APMU_PCIE_C_SLAVE>;
+		reset-names = "dbi", "mstr", "slv";
+		linux,pci-domain = <2>;
+		max-link-speed = <3>;
+		spacemit,apmu = <&syscon_apmu 0x1c8>;
+		status = "disabled";
+
+		pcie2_port: pcie@0 {
+			device_type = "pci";
+			compatible = "pciclass,0604";
+			reg = <0x0 0x0 0x0 0x0 0x0>;
+			bus-range = <0x01 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			ranges;
+		};
+	};
+
+	pcie3_rc: pcie@80c00000 {
+		compatible = "spacemit,k3-pcie";
+		reg = <0x0 0x80c00000 0x0 0x00001000>,
+		      <0x0 0x80f00000 0x0 0x00003f20>,
+		      <0x12 0x80000000 0x0 0x00010000>,
+		      <0x0 0x82a00000 0x0 0x00001000>,
+		      <0x0 0x80d00000 0x0 0x00001000>;
+		reg-names = "dbi", "atu", "config", "link", "dbi2";
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+		clocks = <&syscon_apmu CLK_APMU_PCIE_PORTD_DBI>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTD_MSTE>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTD_SLV>;
+		clock-names = "dbi", "mstr", "slv";
+		msi-parent = <&simsic>;
+		ranges = <0x01000000 0x0 0x00010000 0x12 0x80010000 0x0 0x100000>,
+			 <0x02000000 0x0 0x80110000 0x12 0x80110000 0x0 0x3fef0000>,
+			 <0x43000000 0x14 0x00000000 0x14 0x00000000 0x1 0x00000000>;
+		resets = <&syscon_apmu RESET_APMU_PCIE_D_DBI>,
+			 <&syscon_apmu RESET_APMU_PCIE_D_MASTER>,
+			 <&syscon_apmu RESET_APMU_PCIE_D_SLAVE>;
+		reset-names = "dbi", "mstr", "slv";
+		linux,pci-domain = <3>;
+		max-link-speed = <3>;
+		spacemit,apmu = <&syscon_apmu 0x1e0>;
+		status = "disabled";
+
+		pcie3_port: pcie@0 {
+			device_type = "pci";
+			compatible = "pciclass,0604";
+			reg = <0x0 0x0 0x0 0x0 0x0>;
+			bus-range = <0x01 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			ranges;
+		};
+	};
+
+	pcie4_rc: pcie@81000000 {
+		compatible = "spacemit,k3-pcie";
+		reg = <0x0 0x81000000 0x0 0x00001000>,
+		      <0x0 0x81300000 0x0 0x00003f20>,
+		      <0x12 0xc0000000 0x0 0x00010000>,
+		      <0x0 0x82b00000 0x0 0x00001000>,
+		      <0x0 0x81100000 0x0 0x00001000>;
+		reg-names = "dbi", "atu", "config", "link", "dbi2";
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+		clocks = <&syscon_apmu CLK_APMU_PCIE_PORTE_DBI>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTE_MSTE>,
+			 <&syscon_apmu CLK_APMU_PCIE_PORTE_SLV>;
+		clock-names = "dbi", "mstr", "slv";
+		msi-parent = <&simsic>;
+		ranges = <0x01000000 0x0 0x00000000 0x12 0xc0010000 0x0 0x100000>,
+			 <0x02000000 0x0 0xc0110000 0x12 0xc0110000 0x0 0x3fef0000>,
+			 <0x43000000 0x13 0x00000000 0x13 0x00000000 0x1 0x00000000>;
+		resets = <&syscon_apmu RESET_APMU_PCIE_E_DBI>,
+			 <&syscon_apmu RESET_APMU_PCIE_E_MASTER>,
+			 <&syscon_apmu RESET_APMU_PCIE_E_SLAVE>;
+		reset-names = "dbi", "mstr", "slv";
+		linux,pci-domain = <4>;
+		max-link-speed = <3>;
+		spacemit,apmu = <&syscon_apmu 0x1e8>;
+		status = "disabled";
+
+		pcie4_port: pcie@0 {
+			device_type = "pci";
+			compatible = "pciclass,0604";
+			reg = <0x0 0x0 0x0 0x0 0x0>;
+			bus-range = <0x01 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			ranges;
+		};
+	};
+};
+
+&pinctrl {
+	pcie0_0_cfg: pcie0-0-cfg {
+		pcie0-0-pins {
+			pinmux = <K3_PADCONF(79, 5)>,	/* pcie0 perst */
+				 <K3_PADCONF(81, 5)>;	/* pcie0 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <33>;
+			power-source = <1800>;
+		};
+	};
+
+	pcie0_1_cfg: pcie0-1-cfg {
+		pcie0-1-pins {
+			pinmux = <K3_PADCONF(79, 5)>,	/* pcie0 perst */
+				 <K3_PADCONF(81, 5)>;	/* pcie0 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie2_0_cfg: pcie2-0-cfg {
+		pcie2-0-pins {
+			pinmux = <K3_PADCONF(25, 4)>,	/* pcie2 perst */
+				 <K3_PADCONF(27, 4)>;	/* pcie2 clkreq */
+
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie3_0_cfg: pcie3-0-cfg {
+		pcie3-0-pins {
+			pinmux = <K3_PADCONF(3, 4)>,	/* pcie3 perst */
+				 <K3_PADCONF(5, 4)>;	/* pcie3 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie4_0_cfg: pcie4-0-cfg {
+		pcie4-0-pins {
+			pinmux = <K3_PADCONF(76, 5)>,	/* pcie4 perst */
+				 <K3_PADCONF(77, 5)>,	/* pcie4 wake */
+				 <K3_PADCONF(78, 5)>;	/* pcie4 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <33>;
+			power-source = <1800>;
+		};
+	};
+
+	pcie4_1_cfg: pcie4-1-cfg {
+		pcie4-1-pins {
+			pinmux = <K3_PADCONF(76, 5)>,	/* pcie4 perst */
+				 <K3_PADCONF(78, 5)>;	/* pcie4 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+};
diff --git a/board/spacemit/k3/MAINTAINERS b/board/spacemit/k3/MAINTAINERS
index c37ca985b46..894bbce9104 100644
--- a/board/spacemit/k3/MAINTAINERS
+++ b/board/spacemit/k3/MAINTAINERS
@@ -7,3 +7,4 @@ F:	configs/spacemit_k3_defconfig
 F:	include/configs/spacemit-k3.h
 F:	arch/riscv/dts/spacemit-k3-binman.dtsi
 F:	arch/riscv/dts/spacemit-k3-u-boot.dtsi
+F:	arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi
-- 
2.34.1

