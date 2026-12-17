Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F04606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xwzTYfUS;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Mww1e3oS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C6A9411A8;
	Thu, 17 Dec 2026 13:34:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SyllogHcDBln; Thu, 17 Dec 2026 13:34:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7EDF0411A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514465;
	b=raTMrEXwpjen3xB/F3+JXW8LvXaFpnrB+A7xInk1ua8g5hQ3i2mdHA2XPMDb3JRpGoys
	 lfHC986veHoYvqCvdVQD+qLJey+VWr9qe73Di6Ul8/Cu5qLXKklQHtmxon3bqSdwb/s3t
	 o/P5J1itzId+INQwnCdnJFsOKAvDRg2Ulq/5uGsmX4nOdxW89CDMsShQCPxtoF1IQi2Io
	 QK0hBkynmnTy09NVKPjMddMqLTh5rOwOcCVNpdiXpKBadAd+4nm6TDdacc00jyplnq5Oy
	 bo/LZpltK8W92JmtyU++ILwea04EOG88+AVupCeO7JgWISteB02vWXz3PUljjk2ki/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514465;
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
	bh=XDVOu0cDuZGkSAFgFAQzOEpRWQ23xWJI7VbD+zpErU4=;
	b=RzHgcJEJ/usyMouXgYGkFp1v+UitExOEmlcCM9J8h4ZJToo89IdHqaOfPeabBBp11Ouc
	 Af6rjpx5/8/8vtVqZP+swMXZYKLZUr2aYttTETA93xunqM8Ldkf/FPLTym/eCL2PwmJAc
	 AAB6M8oj1wZ45tc4X7aa3mWmn+QvTxOsD7MkgTSa7AnqKayY/sxmI99jP6F1PqQH34xBD
	 3VvZAtA3Alkke69Slj1fYa2yMxY1qOQLYWJvAQbxaRJbO8CqY9ReK9XxwBcyWVYvtU93w
	 Zag9r88udmXM7lFqUHoawoka/l0utT7kKRIocnCM/JXFAYnPZKPV3R5Xd4DPKmFUxCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Mww1e3oS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514465;
	bh=XDVOu0cDuZGkSAFgFAQzOEpRWQ23xWJI7VbD+zpErU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xwzTYfUSVkD8YWlNE/f06rVFRN5RH+QkUKNOZ11PfVvDBmyqHTpJc+9zerRgLZq/z
	 jv3gsvFblj0xvV0r1iHUO+au0RDel33CaoZ3m/rw9T+47Mk3bonfl26ZBAecAnb11d
	 yRuNl+jQs97KctgFtLOXgPqO3x66T5RuWRhzmlYFrAPCpurjKh/7pc5HeIul47G7/o
	 eU3lSAuAbgSpS/We3W7Vz70HsXkkpKSA2Ibt0abDwU+5DoP/gmoiviEevKchKnwMbz
	 JpAscXKO99EKlEpe6z+LYNc5/LM5FM7cHxYo5CuxfcBuf3IbSFsuI+dzBhvz7i9IeS
	 125cRFjn9Wv3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7EDF0411A5;
	Thu, 17 Dec 2026 13:34:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D641111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3EABE40F56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 16wuTWwS_Pt1 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:01:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7C7E40C3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=linux.spacemit.com
 header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412
 header.b=Mww1e3oS
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B7C7E40C3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476401;
 bh=XDVOu0cDuZGkSAFgFAQzOEpRWQ23xWJI7VbD+zpErU4=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=Mww1e3oSo7MzRxHN4FFkhr2JGDyXFKp2AcFMQp+dZZcfq0dN4ggYBRIZBW3GEtXFw
 R6b//Jo7i/PSgsAK1IT86Lh/weeX4rxFjnIAmbTHDJbt/NmxVoaci3vJ9rXKP2Xu/C
 hKyRBT048jBDXL7HaS+nMACuv1xpM7b7LdCO3PTk=
X-QQ-mid: esmtpsz19t1797476393t90a40531
X-QQ-Originating-IP: 9HgFpwwTusGtfQ5P7o+Z8JtXJUwkhM2DFJuL+SOMLvQ=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:51 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7371706424991848171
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
Subject: [PATCH 5/8] pci: pcie_dw_spacemit: Support DT lane/speed,
 prefetch iATU and link-down guards
Date: Thu, 17 Dec 2026 10:59:34 +0800
Message-ID: <F7BBB8996A364E36+20261217025937.2239726-5-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NE9nARVDSg9C7C2RXyEfe8/i7obeHjb+DOiehPOdipPp62o60FRG0lbP
 SGg9Knc9uMISdaNn5DQFBYGyxc++Wjw/uAwQQNjKcs/Dpr/aBR1SqCUUQX7CBAlDDykT0sj
 zIuCNkSzrroM4lPpOYmFvp8EiWsLXN/rI6NBS76iGN7cO4vWQtW/0BQSzoPpyDie8ORewFW
 1O21uA5ruLniaCLLbx1KYj2bUY9E5GG/qXGbyscs3PcMSuEV9MYLgQj2ZaMRDvML1e5NFbt
 zCC9+A/jSHRY+m6Z9NKPtbiYJmviDylIe16J2jLOgHqIWUaDhIAyF0tgLLoCvJWsZn+w+ju
 /HH8fYXX7eKc5lc6C5wefAMwS55Hf82sasA9XNkGEpzjHKbKQTU9wO4/OoNxPsSaX3RSHpM
 lJusD4yDJj5tEsq5M/7Uro7roKEdeo1vwd27of/lxDZe/wpQ4o96sVSa1NLQE9cGcyZhVut
 P+LR4mBNLLtbLOhtlXKrNbsc7e+ALqqNxcd6xbj87CsUX+iYEduVLu58qSRkXak8F5yu1ek
 8KExdi8SHPw3aSVP7V7/ehWRqxkQ4IZRPyKRd00JxU7f0h8N0yW/9sZCrp06IM7zsurouud
 /a4Kjxx6I/7DRPpOMywOAw+10iaygYPckhOL10+u8syMAC3UdFKjPFn19JYRIkgOjzlPWui
 cU7PkwKjEfnmtSR3FCyj2RZfBVv+vCrcLu+gbLfXWh0E8ILp0fxqz5xCZBmC4UMxwSmp3TM
 Z39FEoCSbnXYyNLzZqKxp/SqRgaOPfvEqRfREU3vBBYNGfEFVEKFp3LvC6UFGkIZP7v9MTI
 FZWuKGK1QnPdaHiV+UqHSlatwgS0WHhFL+IS0b5aT/Md9pP1bBJkc2q3trNJoPBEIaIAURa
 SOrISf2tdCvO3Tis9FkkSQN5Dl4NcvlQfUrqYHxUpsXArd/w5lHcO3jINLP/xesXKXfOxLt
 NNw7GKAUZb+LR/FwumBOGTThpvJ+lbqjihMM2tpxf4lsU8dqHsR3wf7UM/m8hlesbtfy9GN
 nQ9/u5GnMZ9o3qpX5HdOFry8UkINkcKrMT+kUm8KPNwuhnvfPNDxp+6/k/V/boHy8WQ8G/Y
 TUWSQ2OBr2LNauzmO6bCf2UisxLCwcnII8d6Ns17hE4i69/U822ixE=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add shared DesignWare PCIe configuration support needed by SpacemiT K3
while leaving K1 defaults unchanged:

- Honor DT "num-lanes" and "max-link-speed" properties (defaulting to
  default_link_speed from spacemit_pcie_data, so K1 keeps Gen1 when
  unspecified while newer SoCs can leave hardware speeds untouched).
- Allow per-SoC disabling of ASPM L1 advertisement in LNKCAP.
- Program outbound iATU region 2 when a prefetchable memory window is
  present in DT.
- Allow per-SoC non-fatal link-down probing with read_config/write_config
  guards that return all-ones / no-op for downstream buses behind a down
  link, avoiding repeated link-training timeouts on empty slots.

Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 drivers/pci/pcie_dw_spacemit.c | 122 +++++++++++++++++++++++++++------
 drivers/pci/pcie_dw_spacemit.h |   3 +
 2 files changed, 104 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/pcie_dw_spacemit.c b/drivers/pci/pcie_dw_spacemit.c
index 230cf249acc..a877d484f24 100644
--- a/drivers/pci/pcie_dw_spacemit.c
+++ b/drivers/pci/pcie_dw_spacemit.c
@@ -16,6 +16,9 @@
 #include <generic-phy.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
+#include <linux/delay.h>
+#include <linux/kernel.h>
+#include <pci.h>
 #include <pci.h>
 #include <reset.h>
 
@@ -28,6 +31,8 @@ struct spacemit_pcie_data {
 	u16 device_id;
 	u32 max_phy_count;
 	u32 default_link_speed;
+	bool disable_aspm_l1;
+	bool keep_link_down_alive;
 	int (*init)(struct pcie_dw_spacemit *pci);
 	void (*deinit)(struct pcie_dw_spacemit *pci);
 	bool (*is_link_up)(struct pcie_dw_spacemit *pci);
@@ -47,6 +52,8 @@ struct pcie_dw_spacemit {
 	int			phy_count;
 	struct gpio_desc	pwr_on_gpio;
 	int			power_on_status;
+	u32			num_lanes;
+	u32			max_link_speed;
 };
 
 static inline u32 spacemit_pcie_readl(struct pcie_dw_spacemit *pcie, u32 offset)
@@ -95,14 +102,28 @@ err_exit:
 	return ret;
 }
 
-static void pcie_dw_configure(struct pcie_dw_spacemit *pci, u32 cap_speed)
+static void pcie_dw_configure(struct pcie_dw_spacemit *pci)
 {
 	dw_pcie_dbi_write_enable(&pci->dw, true);
 
-	clrsetbits_le32(pci->dw.dbi_base + PCIE_LINK_CAPABILITY,
-			TARGET_LINK_SPEED_MASK, cap_speed);
-	clrsetbits_le32(pci->dw.dbi_base + PCIE_LINK_CTL_2,
-			TARGET_LINK_SPEED_MASK, cap_speed);
+	/* Do not advertise ASPM L1: some NVMe drives report errors with it */
+	if (pci->data->disable_aspm_l1) {
+		u8 offset = pcie_dw_find_capability(&pci->dw, PCI_CAP_ID_EXP);
+
+		if (offset)
+			clrbits_le32(pci->dw.dbi_base + offset + PCI_EXP_LNKCAP,
+				     PCI_EXP_LNKCAP_ASPM_L1);
+	}
+
+	if (pci->max_link_speed) {
+		clrsetbits_le32(pci->dw.dbi_base + PCIE_LINK_CAPABILITY,
+				TARGET_LINK_SPEED_MASK, pci->max_link_speed);
+		clrsetbits_le32(pci->dw.dbi_base + PCIE_LINK_CTL_2,
+				TARGET_LINK_SPEED_MASK, pci->max_link_speed);
+	}
+
+	if (pci->num_lanes)
+		dw_pcie_link_set_max_link_width(&pci->dw, pci->num_lanes);
 
 	dw_pcie_dbi_write_enable(&pci->dw, false);
 }
@@ -132,7 +153,7 @@ static bool wait_link_up(struct pcie_dw_spacemit *pci)
 	return true;
 }
 
-static bool spacemit_pcie_link_up(struct pcie_dw_spacemit *pci, u32 cap_speed)
+static bool spacemit_pcie_link_up(struct pcie_dw_spacemit *pci)
 {
 	u32 reg;
 
@@ -141,7 +162,7 @@ static bool spacemit_pcie_link_up(struct pcie_dw_spacemit *pci, u32 cap_speed)
 		return true;
 	}
 
-	pcie_dw_configure(pci, cap_speed);
+	pcie_dw_configure(pci);
 
 	/* Initiate link training */
 	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
@@ -303,22 +324,43 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	pcie_dw_setup_host(&pci->dw);
 	spacemit_pcie_init_id(pci);
 
-	if (!spacemit_pcie_link_up(pci, pci->data->default_link_speed)) {
+	if (!spacemit_pcie_link_up(pci)) {
 		printf("PCIE-%d: Link down\n", dev_seq(dev));
-		ret = -ENODEV;
-		goto err_deinit;
+		if (!pci->data->keep_link_down_alive) {
+			ret = -ENODEV;
+			goto err_deinit;
+		}
+	} else {
+		printf("PCIE-%d: Link up (Gen%d-x%d, Bus%d)\n", dev_seq(dev),
+		       pcie_dw_get_link_speed(&pci->dw),
+		       pcie_dw_get_link_width(&pci->dw),
+		       hose->first_busno);
 	}
 
-	printf("PCIE-%d: Link up (Gen%d-x%d, Bus%d)\n", dev_seq(dev),
-	       pcie_dw_get_link_speed(&pci->dw),
-	       pcie_dw_get_link_width(&pci->dw),
-	       hose->first_busno);
+	if (pci->dw.mem.size) {
+		ret = pcie_dw_prog_outbound_atu_unroll(&pci->dw,
+						       PCIE_ATU_REGION_INDEX0,
+						       PCIE_ATU_TYPE_MEM,
+						       pci->dw.mem.phys_start,
+						       pci->dw.mem.bus_start,
+						       pci->dw.mem.size);
+		if (ret)
+			goto err_deinit;
+	}
 
-	pcie_dw_prog_outbound_atu_unroll(&pci->dw, PCIE_ATU_REGION_INDEX0,
-					 PCIE_ATU_TYPE_MEM,
-					 pci->dw.mem.phys_start,
-					 pci->dw.mem.bus_start,
-					 pci->dw.mem.size);
+	if (pci->dw.prefetch.size) {
+		/* pcie_dw_prog_outbound_atu_unroll() takes a u32 size; clamp 4 GiB windows */
+		u32 prefetch_size = min_t(u64, pci->dw.prefetch.size, U32_MAX);
+
+		ret = pcie_dw_prog_outbound_atu_unroll(&pci->dw,
+						       PCIE_ATU_REGION_INDEX2,
+						       PCIE_ATU_TYPE_MEM,
+						       pci->dw.prefetch.phys_start,
+						       pci->dw.prefetch.bus_start,
+						       prefetch_size);
+		if (ret)
+			goto err_deinit;
+	}
 
 	return 0;
 
@@ -394,6 +436,10 @@ static int pcie_dw_spacemit_of_to_plat(struct udevice *dev)
 		return ret;
 	}
 
+	pcie->num_lanes = dev_read_u32_default(dev, "num-lanes", 0);
+	pcie->max_link_speed = dev_read_u32_default(dev, "max-link-speed",
+						    pcie->data->default_link_speed);
+
 	if (CONFIG_IS_ENABLED(DM_GPIO))
 		gpio_request_by_name(dev, "k1x,pwr_on", 0, &pcie->pwr_on_gpio,
 				     GPIOD_IS_OUT);
@@ -402,9 +448,43 @@ static int pcie_dw_spacemit_of_to_plat(struct udevice *dev)
 	return 0;
 }
 
+/*
+ * Nothing answers behind the root port while the link is down, so do not
+ * send config requests there when keeping an empty slot probed.
+ */
+static int pcie_dw_spacemit_read_config(const struct udevice *bus,
+					pci_dev_t bdf, uint offset,
+					ulong *valuep, enum pci_size_t size)
+{
+	struct pcie_dw_spacemit *pci = dev_get_priv(bus);
+
+	if (pci->data->keep_link_down_alive &&
+	    PCI_BUS(bdf) != pci->dw.first_busno &&
+	    !pci->data->is_link_up(pci)) {
+		*valuep = pci_get_ff(size);
+		return 0;
+	}
+
+	return pcie_dw_read_config(bus, bdf, offset, valuep, size);
+}
+
+static int pcie_dw_spacemit_write_config(struct udevice *bus, pci_dev_t bdf,
+					 uint offset, ulong value,
+					 enum pci_size_t size)
+{
+	struct pcie_dw_spacemit *pci = dev_get_priv(bus);
+
+	if (pci->data->keep_link_down_alive &&
+	    PCI_BUS(bdf) != pci->dw.first_busno &&
+	    !pci->data->is_link_up(pci))
+		return 0;
+
+	return pcie_dw_write_config(bus, bdf, offset, value, size);
+}
+
 static const struct dm_pci_ops pcie_dw_spacemit_ops = {
-	.read_config	= pcie_dw_read_config,
-	.write_config	= pcie_dw_write_config,
+	.read_config	= pcie_dw_spacemit_read_config,
+	.write_config	= pcie_dw_spacemit_write_config,
 };
 
 static const struct spacemit_pcie_data k1_pcie_data = {
diff --git a/drivers/pci/pcie_dw_spacemit.h b/drivers/pci/pcie_dw_spacemit.h
index 0034b1a0231..0f9996baa18 100644
--- a/drivers/pci/pcie_dw_spacemit.h
+++ b/drivers/pci/pcie_dw_spacemit.h
@@ -11,6 +11,9 @@
 
 #include <linux/bitops.h>
 
+/* Outbound iATU region 2 for the prefetchable memory window */
+#define PCIE_ATU_REGION_INDEX2		(0x2 << 0)
+
 #define PLR_OFFSET			0x700
 #define PCIE_PORT_DEBUG0		(PLR_OFFSET + 0x28)
 #define PORT_LOGIC_LTSSM_STATE_MASK	0x1f
-- 
2.34.1

