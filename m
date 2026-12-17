Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D439606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L5yg73yf;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=bfnik0Gd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF3298231E;
	Thu, 17 Dec 2026 13:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TheKMfHz0qoU; Thu, 17 Dec 2026 13:34:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D49BB8229B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514467;
	b=PQHPiaviEZcBVSdoL7m3mgWiXKI8r27S0nd/ygj2HPLz81z1TNJtTrvKaFLfWrHzptFk
	 EfxmKslUNMs8ylo3IaIUU93cOHj1yMtJX/4SjnifEcR/Tx2QE/9FMmKK2Jn9oviu15sJS
	 nm5X2yo5bwdHu7mE39d9FDIcpUc3TRkw90eQ4xB/Ffi5nb8ROfwBVp/mcrK79x/StyzHM
	 kkZT/UUKKZKLj5kWyDxiW4Feg7hSMlvv9YpIYaEpElbgteb/suXABhP5zynSmZmJYY726
	 x3cuqlT22rXXlbn+l8uX4OF7QsT9DhOy+GefoU/eoD5IRnQxtF5rQGHbzvbA/CrxWjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514467;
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
	bh=LEtUbRuiLlxRoBnTxrM2/iHt9cL3nrNQmXCRxmc1loU=;
	b=YF2ZjpajHu8gX6mHpzRY7ttjNMlUHUrwaJgQyrJqq9Uw+u+XFw22w2K+VLI5Zd3U/Ze2
	 ARIk8oGYbdJjzWT5Uk5eQNhLsIOHP+aF6kfTtTR2T9rc2d0pPt9QGtUY0WcRT+wkaX6Vc
	 tvtgWd7H8DMcra3udob++NculjuKHecm/vDuVzlp8dzLLJohTYvktEWezRhCvKCQskdii
	 JXft0Hl0p+o4gtUQOun8iumPdvv9eLAvymiBkkTnI58iOxXslik5UJ+PtMg7sd861c9sL
	 Qmsi3JBugb9kb5KwhP94y8ZqKj9VxMqjk+4nQKPoM3CuEy9zfBPunAsRL4nTcd5CSSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=bfnik0Gd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514467;
	bh=LEtUbRuiLlxRoBnTxrM2/iHt9cL3nrNQmXCRxmc1loU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L5yg73yf8MtZqGtD/fkLJnPlIKTh9PvMeg5hpvp2Gxg6732YBfAro4eblNdRlaUo9
	 I1q2G/0IVljfVD2xaJdWf0oHKOD/RF97mskQBsJryOE+WQALxko+C45mVixyCFMMQ7
	 YewQdFpeWx+pNeigCsiTwSX3Wo7wEAqFOWqaT7Et3Ip6SV2lyVDRx0wMSdJtlaPv1G
	 oPYAwgPJwcGioNGr1oCGu217NmHpmAIB7FiifqbZIAPhkOw5w9bfLpvbFloMxK5n+J
	 5qtrLZtCw/6Y7ZNvKNZielAAJpmBN/Uo+MCvgJORw2GGpspqp+l97Y6PScrFHE+psj
	 JLxkTvrVfbAVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D49BB8229B;
	Thu, 17 Dec 2026 13:34:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A64E675E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8CCBC810DF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YdM3kwncFPqi for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B2EE881091
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=linux.spacemit.com
 header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412
 header.b=bfnik0Gd
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B2EE881091
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476397;
 bh=LEtUbRuiLlxRoBnTxrM2/iHt9cL3nrNQmXCRxmc1loU=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=bfnik0Gd626qSwd/kgaTFsZwcdnKjP/gLg+vJAHRI4ajNxQimdkaRaArLsx/dOjuk
 8e1VLvVjT9z0wM0rURBlYTNo1LDkJSiFDrHLA6goxKkzIREckaTqyXSOMXgTzrNYy8
 gARVReAXRtHX85Xbv6xxfpJks2n6nISawIirfuSk=
X-QQ-mid: esmtpsz19t1797476390te6e68c03
X-QQ-Originating-IP: i9UBASOUxhdG8TXGjA4TcF5+m7miU9GpCXkUS3ESPJw=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:48 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6995034068126851369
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
Subject: [PATCH 4/8] pci: pcie_dw_spacemit: Introduce per-SoC data and
 multi-PHY support
Date: Thu, 17 Dec 2026 10:59:33 +0800
Message-ID: <F2503BFED4A80BE1+20261217025937.2239726-4-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NofM+OuTU3f7Ve9UVoznpfiGsVr89IKPO/gVZkUo8ZNjroKTFIZg9K80
 pCiENeTRTLSrcdwImtBmzWRgH1zx7JCmsXLLFM4b2nxoRGGxIq1OsLgFJk2CA1yg+BHa2Zk
 GRkEFeZa/E/Z7AORWQjvWZT9ZQKDRWbjHNegAwxj7o21H/ELbMR1aySJlsEYdxnccyrxYE5
 qnUWtRgFpqsf2gaj4U+4SZZckYDe6b25U84qcbqMFjyjBOTtSmyjXWDDusZkD8exY8J6DLb
 Wd7vra7NCOlGqSbywdJGt1Jh1AZOX/3Vhovk82UGCPhTSIEqmquIJl5duMwPlq+SiujRSdN
 shZrihUsQNl8lN2XeGgXjsrUSyHzmhJbWbgd/OzUWy4BCVdMCycTvXwEWHplYyLwYwh9PhO
 BEHhQo3j6xqJJr4/CVbp3c6qWUVcaCycQ8hOPegy2ffjfQTwLaNJsXlF45WeJP2HJUGx92Z
 G/LlFg5GNYh00Fh+ZrPUtf/7bi352ZOwiopheq3yqcaPyA9FSRokjYVG0eKvf1YQz4+SPty
 d7TObcw5y7YeFXpWfNJPN6Iq+QtmEaaWw3qmyyJegGhM8n9oFnvrpdTEKoZWzUWoOF1nCc2
 hVFzBrFiQSFa6EqDgsljJRKWDhicd/OUX4V2buUUU3D0vMbsHpFteo7s8P2r8qAlslD0o9W
 8Fe7B6LjrI4ogmSjzRfrt8PgTGJdRmBHqFv8x2EkEbNkJElYgVM+KQOizRSM1xE++cjksyX
 beT+ckJstBOOflycRaYGVv6nPZic3kIqbHJv9AvcCDcRwmEhYhTaH1XIlzpPig4VxMg8TeB
 AgZ09JGZ5tvU8f4jp94lCsNwnYg4caDJ7iV/mwNtz44X+Ck7B/6uSCVm5wiWSRXzO5zjZhc
 IIooa0UBRuhtxb/9oS/KtPv08Ldl+uh/9r99+LCj7+2vR9wP9Xw3mdItrlqJ/1tcG3hvk1A
 +wYgVX/jUkWDKMgGO+TFU26riujWeJj/IjeRaQTkcXZfXjZrjymVG6Qmo3O69a9WqVA3EoJ
 ZzE4sJ3jJzC7j4a2Sb6iCoPdbHWOQ8DD6wJuPKatpq/vChHQN8hw3b8FNXaz/YQSwpofKNm
 s0QaTW3pD8aqQ8tOV7lXrdUwfLgObk6dDGRROKpLDx2OUPB/mwFcLhOGVHcqnhuSQ==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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

Introduce struct spacemit_pcie_data callbacks (init, deinit, is_link_up),
an optional .remove() hook with DM_FLAG_OS_PREPARE (so SoCs with a
deinit callback cleanly stop the port before OS handoff), and multi-PHY
support looked up on the root port child node (device_type = "pci") to
prepare for additional SpacemiT SoCs.

Existing K1 bring-up order, link speed, and link-down behavior are kept
unchanged (k1_pcie_data leaves deinit NULL).

Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 drivers/pci/pcie_dw_spacemit.c | 225 +++++++++++++++++++++++++--------
 drivers/pci/pcie_dw_spacemit.h |   1 +
 2 files changed, 170 insertions(+), 56 deletions(-)

diff --git a/drivers/pci/pcie_dw_spacemit.c b/drivers/pci/pcie_dw_spacemit.c
index f8aefdc7094..230cf249acc 100644
--- a/drivers/pci/pcie_dw_spacemit.c
+++ b/drivers/pci/pcie_dw_spacemit.c
@@ -22,15 +22,29 @@
 #include "pcie_dw_common.h"
 #include "pcie_dw_spacemit.h"
 
+struct pcie_dw_spacemit;
+
+struct spacemit_pcie_data {
+	u16 device_id;
+	u32 max_phy_count;
+	u32 default_link_speed;
+	int (*init)(struct pcie_dw_spacemit *pci);
+	void (*deinit)(struct pcie_dw_spacemit *pci);
+	bool (*is_link_up)(struct pcie_dw_spacemit *pci);
+};
+
 struct pcie_dw_spacemit {
 	/* Must be first member of the struct */
 	struct pcie_dw dw;
+	const struct spacemit_pcie_data *data;
 	void __iomem		*apmu_base;
 	u32			apmu_offset;
 	void __iomem		*phy_ahb;	/* DT "link" */
 
 	struct clk_bulk		clks;
 	struct reset_ctl_bulk	rsts;
+	struct phy		phys[SPACEMIT_PCIE_MAX_PHYS];
+	int			phy_count;
 	struct gpio_desc	pwr_on_gpio;
 	int			power_on_status;
 };
@@ -46,6 +60,41 @@ static inline void spacemit_pcie_writel(struct pcie_dw_spacemit *pcie,
 	writel(value, pcie->apmu_base + pcie->apmu_offset + offset);
 }
 
+static int spacemit_pcie_phys_init(struct pcie_dw_spacemit *pci)
+{
+	int i, ret;
+
+	for (i = 0; i < pci->phy_count; i++) {
+		ret = generic_phy_init(&pci->phys[i]);
+		if (ret) {
+			dev_err(pci->dw.dev, "failed to init PHY %d: %d\n",
+				i, ret);
+			goto err_exit;
+		}
+	}
+
+	for (i = 0; i < pci->phy_count; i++) {
+		ret = generic_phy_power_on(&pci->phys[i]);
+		if (ret) {
+			dev_err(pci->dw.dev, "failed to power on PHY %d: %d\n",
+				i, ret);
+			goto err_power_off;
+		}
+	}
+
+	return 0;
+
+err_power_off:
+	while (--i >= 0)
+		generic_phy_power_off(&pci->phys[i]);
+	i = pci->phy_count;
+err_exit:
+	while (--i >= 0)
+		generic_phy_exit(&pci->phys[i]);
+
+	return ret;
+}
+
 static void pcie_dw_configure(struct pcie_dw_spacemit *pci, u32 cap_speed)
 {
 	dw_pcie_dbi_write_enable(&pci->dw, true);
@@ -58,7 +107,7 @@ static void pcie_dw_configure(struct pcie_dw_spacemit *pci, u32 cap_speed)
 	dw_pcie_dbi_write_enable(&pci->dw, false);
 }
 
-static bool is_link_up(struct pcie_dw_spacemit *pci)
+static bool k1_pcie_is_link_up(struct pcie_dw_spacemit *pci)
 {
 	u32 val;
 
@@ -73,7 +122,7 @@ static bool wait_link_up(struct pcie_dw_spacemit *pci)
 	unsigned long timeout;
 
 	timeout = get_timer(0) + PCIE_LINK_UP_TIMEOUT_MS;
-	while (!is_link_up(pci)) {
+	while (!pci->data->is_link_up(pci)) {
 		if (get_timer(0) > timeout) {
 			dev_dbg(pci->dw.dev, "LTSSM link training timeout\n");
 			return false;
@@ -83,12 +132,11 @@ static bool wait_link_up(struct pcie_dw_spacemit *pci)
 	return true;
 }
 
-static bool pcie_dw_spacemit_pcie_link_up(struct pcie_dw_spacemit *pci,
-					  u32 cap_speed)
+static bool spacemit_pcie_link_up(struct pcie_dw_spacemit *pci, u32 cap_speed)
 {
 	u32 reg;
 
-	if (is_link_up(pci)) {
+	if (pci->data->is_link_up(pci)) {
 		dev_info(pci->dw.dev, "PCIe link already up\n");
 		return true;
 	}
@@ -113,38 +161,74 @@ static bool pcie_dw_spacemit_pcie_link_up(struct pcie_dw_spacemit *pci,
 	return true;
 }
 
-static void spacemit_pcie_set_rc_mode(struct pcie_dw_spacemit *pci)
+static ofnode spacemit_pcie_find_port_node(struct udevice *dev)
 {
-	u32 reg;
+	ofnode subnode;
 
-	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
-	reg |= DEVICE_TYPE_RC | PCIE_AUX_PWR_DET;
-	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+	ofnode_for_each_subnode(subnode, dev_ofnode(dev)) {
+		const char *type = ofnode_read_string(subnode, "device_type");
 
-	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
-	reg |= PCIE_IGNORE_PERSTN;
-	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+		if (type && !strcmp(type, "pci"))
+			return subnode;
+	}
+
+	return ofnode_null();
 }
 
-static void spacemit_pcie_host_init(struct pcie_dw_spacemit *pci)
+static int spacemit_pcie_parse_port(struct udevice *dev,
+				    struct pcie_dw_spacemit *pci)
 {
-	u32 reg;
+	ofnode port;
+	int i, ret;
 
-	/* Deassert fundamental reset (drive PERST# high) */
-	mdelay(PCIE_T_PVPERL_MS);
-	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
-	reg &= ~PCIE_RC_PERST;
-	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+	/* PHYs are described on the root port child node */
+	port = spacemit_pcie_find_port_node(dev);
+	if (!ofnode_valid(port)) {
+		dev_err(dev, "failed to find PCIe port node\n");
+		return -ENODEV;
+	}
+
+	pci->phy_count = 0;
+	for (i = 0; i < pci->data->max_phy_count; i++) {
+		ret = generic_phy_get_by_index_nodev(port, i, &pci->phys[i]);
+		if (ret == -ENOENT)
+			break;
+		if (ret) {
+			dev_err(dev, "failed to get PHY %d: %d\n", i, ret);
+			return ret;
+		}
+		pci->phy_count++;
+	}
+
+	if (!pci->phy_count) {
+		dev_err(dev, "no PCIe PHY specified\n");
+		return -ENODEV;
+	}
+
+	return 0;
 }
 
 static void spacemit_pcie_init_id(struct pcie_dw_spacemit *pci)
 {
 	dw_pcie_dbi_write_enable(&pci->dw, true);
 	writew(SPACEMIT_PCIE_VENDOR_ID, pci->dw.dbi_base + PCI_VENDOR_ID);
-	writew(SPACEMIT_PCIE_DEVICE_ID_K1, pci->dw.dbi_base + PCI_DEVICE_ID);
+	writew(pci->data->device_id, pci->dw.dbi_base + PCI_DEVICE_ID);
 	dw_pcie_dbi_write_enable(&pci->dw, false);
 }
 
+static void k1_pcie_set_rc_mode(struct pcie_dw_spacemit *pci)
+{
+	u32 reg;
+
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg |= DEVICE_TYPE_RC | PCIE_AUX_PWR_DET;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg |= PCIE_IGNORE_PERSTN;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+}
+
 static void k1_pcie_power_gpio(struct pcie_dw_spacemit *pci, bool on)
 {
 	int gpio_val;
@@ -158,15 +242,10 @@ static void k1_pcie_power_gpio(struct pcie_dw_spacemit *pci, bool on)
 	dm_gpio_set_value(&pci->pwr_on_gpio, gpio_val);
 }
 
-static int pcie_dw_spacemit_probe(struct udevice *dev)
+static int k1_pcie_init(struct pcie_dw_spacemit *pci)
 {
-	struct pcie_dw_spacemit *pci = dev_get_priv(dev);
-	struct udevice *ctlr = pci_get_controller(dev);
-	struct pci_controller *hose = dev_get_uclass_priv(ctlr);
-	struct phy phy0;
-	ofnode port;
-	int ret;
 	u32 reg;
+	int ret;
 
 	clk_enable_bulk(&pci->clks);
 	reset_deassert_bulk(&pci->rsts);
@@ -180,19 +259,6 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	reg |= PCIE_RC_PERST;
 	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
 
-	/* The PHY is described on the root port child node */
-	port = ofnode_first_subnode(dev_ofnode(dev));
-	if (!ofnode_valid(port)) {
-		dev_err(dev, "failed to find PCIe port node\n");
-		return -ENODEV;
-	}
-
-	ret = generic_phy_get_by_index_nodev(port, 0, &phy0);
-	if (ret) {
-		dev_err(dev, "failed to get PCIe PHY: %d\n", ret);
-		return ret;
-	}
-
 	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
 	reg |= DEVICE_TYPE_RC | APP_HOLD_PHY_RST | PCIE_PHY_LANE_CTRL_MASK;
 	reg &= ~GLOBAL_PHY_RST;
@@ -200,30 +266,47 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	reg &= ~(u32)APP_HOLD_PHY_RST;
 	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
 
-	ret = generic_phy_init(&phy0);
-	if (ret) {
-		dev_err(dev, "failed to init PHY: %d\n", ret);
+	ret = spacemit_pcie_phys_init(pci);
+	if (ret)
 		return ret;
-	}
 
-	ret = generic_phy_power_on(&phy0);
-	if (ret) {
-		dev_err(dev, "failed to power on PHY: %d\n", ret);
-		return ret;
-	}
+	k1_pcie_set_rc_mode(pci);
+	k1_pcie_power_gpio(pci, true);
+
+	/* Deassert fundamental reset (drive PERST# high) */
+	mdelay(PCIE_T_PVPERL_MS);
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg &= ~PCIE_RC_PERST;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+
+	return 0;
+}
+
+static int pcie_dw_spacemit_probe(struct udevice *dev)
+{
+	struct pcie_dw_spacemit *pci = dev_get_priv(dev);
+	struct udevice *ctlr = pci_get_controller(dev);
+	struct pci_controller *hose = dev_get_uclass_priv(ctlr);
+	int ret;
 
 	pci->dw.first_busno = dev_seq(dev);
 	pci->dw.dev = dev;
 
-	spacemit_pcie_set_rc_mode(pci);
-	k1_pcie_power_gpio(pci, true);
-	spacemit_pcie_host_init(pci);
+	ret = spacemit_pcie_parse_port(dev, pci);
+	if (ret)
+		return ret;
+
+	ret = pci->data->init(pci);
+	if (ret)
+		return ret;
+
 	pcie_dw_setup_host(&pci->dw);
 	spacemit_pcie_init_id(pci);
 
-	if (!pcie_dw_spacemit_pcie_link_up(pci, LINK_SPEED_GEN_1)) {
+	if (!spacemit_pcie_link_up(pci, pci->data->default_link_speed)) {
 		printf("PCIE-%d: Link down\n", dev_seq(dev));
-		return -ENODEV;
+		ret = -ENODEV;
+		goto err_deinit;
 	}
 
 	printf("PCIE-%d: Link up (Gen%d-x%d, Bus%d)\n", dev_seq(dev),
@@ -238,6 +321,22 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 					 pci->dw.mem.size);
 
 	return 0;
+
+err_deinit:
+	if (pci->data->deinit)
+		pci->data->deinit(pci);
+
+	return ret;
+}
+
+static int pcie_dw_spacemit_remove(struct udevice *dev)
+{
+	struct pcie_dw_spacemit *pci = dev_get_priv(dev);
+
+	if (pci->data && pci->data->deinit)
+		pci->data->deinit(pci);
+
+	return 0;
 }
 
 static int pcie_dw_spacemit_of_to_plat(struct udevice *dev)
@@ -247,6 +346,10 @@ static int pcie_dw_spacemit_of_to_plat(struct udevice *dev)
 	fdt_addr_t addr;
 	int ret;
 
+	pcie->data = (const struct spacemit_pcie_data *)dev_get_driver_data(dev);
+	if (!pcie->data)
+		return -EINVAL;
+
 	pcie->dw.dbi_base = dev_read_addr_name_ptr(dev, "dbi");
 	if (!pcie->dw.dbi_base)
 		return -EINVAL;
@@ -304,8 +407,16 @@ static const struct dm_pci_ops pcie_dw_spacemit_ops = {
 	.write_config	= pcie_dw_write_config,
 };
 
+static const struct spacemit_pcie_data k1_pcie_data = {
+	.device_id		= SPACEMIT_PCIE_DEVICE_ID_K1,
+	.max_phy_count		= 1,
+	.default_link_speed	= LINK_SPEED_GEN_1,
+	.init			= k1_pcie_init,
+	.is_link_up		= k1_pcie_is_link_up,
+};
+
 static const struct udevice_id pcie_dw_spacemit_ids[] = {
-	{ .compatible = "spacemit,k1-pcie" },
+	{ .compatible = "spacemit,k1-pcie", .data = (ulong)&k1_pcie_data },
 	{ }
 };
 
@@ -316,5 +427,7 @@ U_BOOT_DRIVER(pcie_dw_spacemit) = {
 	.ops		= &pcie_dw_spacemit_ops,
 	.of_to_plat	= pcie_dw_spacemit_of_to_plat,
 	.probe		= pcie_dw_spacemit_probe,
+	.remove		= pcie_dw_spacemit_remove,
 	.priv_auto	= sizeof(struct pcie_dw_spacemit),
+	.flags		= DM_FLAG_OS_PREPARE,
 };
diff --git a/drivers/pci/pcie_dw_spacemit.h b/drivers/pci/pcie_dw_spacemit.h
index 7bee6df986b..0034b1a0231 100644
--- a/drivers/pci/pcie_dw_spacemit.h
+++ b/drivers/pci/pcie_dw_spacemit.h
@@ -18,6 +18,7 @@
 
 #define PCIE_LINK_UP_TIMEOUT_MS		1000
 #define PCIE_T_PVPERL_MS		100
+#define SPACEMIT_PCIE_MAX_PHYS		6
 
 /* Vendor and device IDs */
 #define SPACEMIT_PCIE_VENDOR_ID		0x201f
-- 
2.34.1

