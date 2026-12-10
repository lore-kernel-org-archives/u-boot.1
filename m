Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27654606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZJ0qAhOS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+Xn575G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6D7A81F21;
	Thu, 10 Dec 2026 02:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7QilvRRr9va; Thu, 10 Dec 2026 02:28:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0481381FB7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796869732;
	b=oaeEMa0GUuEAKRiHYdtlyS/fPdIFChJDrVYgSRsYJbiQk/EQhNuxQ8+8dn5ejI5t94Mj
	 h9Sn5KUpLZn+mbDhmBwUemEPGip/ezhzw5VFYYcmUV31Rt//Q08t3cv1uSx17HGcNZrp4
	 0NtzEaNc1CxrbJvIwIIT11bLPVdYFUuAzW4NGAeOiu2qfEHKRQydG3M+1B9bEv4LzWjd7
	 L65j0DrENLfMO4GyZSTz79mUSmhfUA6FTBOe2Q2jnC4J8rlRang5M5Z08EmtQOVc2OsZ6
	 eg7nIGx9f3JlkHZ9a4t8KLRrw0hefhY3kPlbPsiseRnmkSKNeNErEyR3X0JZK4oyCDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796869732;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Rtk8f+nvFRfKOW8sdJbosnkX1HHQa8WDDSPKduT3ut0=;
	b=JqI+o1L3UsFHbtGf1T/erTu83vbPF1+pwNohs2lulPjj3nzKMQU80ew+MXvvLwgk/ddm
	 H5aEcaysxRhmZxaQ0GM2ZbLosW4YZqRX0x4sAZRezTwKVrGUDeT5QSqg3+NdNfrXb8ZyF
	 8vv6JYaWhErg0lNqh2Cxbw6i7kS2KkTS68p+m2WtLov5oV6UZRIHi3BxHPXuz1aCGVrN1
	 +rOnRRTUMW42Hn1a+V6gzlWloLhMAXVIVUZs1y/l28aUDT/eYSwK858qWkOcbrYYRWLs2
	 zZOOxoXf5wJPj2R+ZttiZLLqUIRQZ834YB6KLI0+wm4yn7YXy480Y2RAk1reNg+pN6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+Xn575G;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796869732;
	bh=Rtk8f+nvFRfKOW8sdJbosnkX1HHQa8WDDSPKduT3ut0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZJ0qAhOSVjQEHYAwyTccVAPctmo0+OrF5hNKUKJTy8vq1lPCC0nctwxbo6d8NwLuY
	 BSPIn+w5IRJuc1b6f6C6zWjbY2/Ow3VAAiJyuqJv3DwOa7KqOOIbc7oXFtuanh1l8V
	 oR49gIXC/KlTFEWJaI66JU9PmNEsS9GB1c2Q1K+dQzhnixQ5VaH4JGQHWGqpboOZmo
	 TcCJR5BJ3V7SOhcdmdhqIPree664MafZ7r8S7RbER+JL1t9gVwtaTtaBFXkKf2FpLT
	 W9QyoIWvF1p8EqGRqrRgrNV5FmrxKulCB8on5JGTyt10lmdECUHsJmDTXJsrhKbpfy
	 O3daEgcPlx0jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0481381FB7;
	Thu, 10 Dec 2026 02:28:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 76F5E2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 685AE81F2B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ot5J48b3tz7c for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9AF1D81F15
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G+Xn575G
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9AF1D81F15
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:47 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38190551625so2539271eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796869726; x=1797474526;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rtk8f+nvFRfKOW8sdJbosnkX1HHQa8WDDSPKduT3ut0=;
 b=G+Xn575GTiUWXhqwacq2Am5dn8pMv7ekO5Hv7CNnDcDhvGByoZh/GGt3Vtds4g5FgL
 LQkqD4DVlK/fIZLFlj5hrlzrOfy1CVmyXW0W0LqRjBJamulUK9BqovhSXfC5SZ274A+b
 ujfTsavvUdEY1UCZVquQAzpaMSiXKJzsZ98iGaFojW7/aNC5qEGnPky7HLJiP66GLylH
 83da0D4y8Q1NYy89TKQa0qA+dEikMsoMSInUg8lEtI+ttQYEXZEZwfnIrXrqEcPSeHOC
 P2Qmh0TwVKqmsqPvvnzSe4TkS/uCO3sBbwBH4bQKBgCTu9Q8bS0PrlDdEpUNAkk3keTj
 PLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796869726; x=1797474526;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Rtk8f+nvFRfKOW8sdJbosnkX1HHQa8WDDSPKduT3ut0=;
 b=s6J28xua7m9R296pDVTEifjadkH1JtRMzHP0I1tyYkZps4JUUFMw7CAoS+q/EqfP4z
 s01fcKuAWH8UbINZ+T9kaonVyTRNQ+1Fl+uZIAKS6+Tt0UZ8/jw9dpR5YsFPm1QYlqwK
 Dvlk8aTqKwk39riB9A9706eYaP+RPVGCh+BMkzTP/bEc5ityBdFGgaLTNHM0ajihj3kz
 sVQ6zG+rOUTjoOGtquMk8nDLdv7MvNyYikx5SJlGq3XzGz+6/NiH0lU7hh3F1tRHlG3r
 VAONdDSfkrQSQ3F2xBlXgt97JOd8irsvkzOpwLCK8IU/mRdTQS94gIo+CFCzaUuUonsr
 WJ0w==
X-Forwarded-Encrypted: i=1;
 AL+hErH8BxGSMWvDzUj4Q08KSgNqWTFy10gsKrtR6pipmSf5y1AJNMEkopnFxWhFmUTVgR4PQ8Jvp6A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9rUTgZQmTvDIsOQNqeRTkt386PewpIofImD0bEhBhuiXdJS0Dk
 khyYeHOVv4gk8kAMeJLX7TXokuIx3+WTK6qtg7DGFNTD3w0Ou7gvAxwP
X-Gm-Gg: AZFdTZcOeJXR7ivPmR8YbO0wcTAOte0MkF4j0u7CIyHoE+Ru1IiXZ8mhIet1tdeIphv
 G4jvptcuj2bJJ1iK5e+SziJGVtjRXaG7ITE7+xMC5vYsdZlAHx/9EOCFXZrjc9z7E9QIAGnrlAW
 6yB7vGxTVLTyWHbox4NH2dKhnQcRjjiYJjgeXsghJAYZoH8zCo9zE+MPQDAHgaNcyWOm/+93MNh
 seXF92hgcJfOW4CoowSLEWr6g9QwxbSrBRZsYaR9S7To/pje2DS1OIIvs6GlErCBjI9eV5PdtYn
 n5j2v9L66EBoMK9VQxPp5uNciXEM7+mMOomgl0Je7VAoYg395VN7zSHAsB30YgXHK2OQauNszDw
 lLSrhcyaT5kB/7qET4SXj6XPtxn+TF6ijUz92PUVmEg2Iexva8hsgodWcOqZLr2Vzui7BcUAJqJ
 lcsZFoMyp0Jf0FjQQQMT1otiigeYTEN/ojbsLYhhig2BzaYBwlRBJUuk23YDt7OwTUjxVgwxyTb
 Od1MMHDoUqoEPLMq2JSUm2mbLjqrncNYc6++uQim+28u0J7Rdg1m16KtJDO1Zha4WdPHwZNckzJ
 Fa4QINDI5Cw16jmxtBkkh9QJzLWmCufbejMxLmeIF81eT8LJmJ3xwRJQF74ZmdAhuN9Rj+XorYI
 =
X-Received: by 2002:a05:693c:8642:10b0:387:465a:8e77 with SMTP id
 5a478bee46e88-389bc58f6f4mr4573862eec.16.1796869726166; 
 Wed, 09 Dec 2026 18:28:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef98e94sm12111531eec.20.2026.12.09.18.28.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:28:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bin Meng <bmeng.cn@gmail.com>, Quentin Schulz <u-boot@0leil.net>,
 Tom Rini <trini@konsulko.com>, Denis Mukhin <dmukhin@ford.com>,
 Oleg Kombarov <ok563595@gmail.com>, u-boot@lists.u-boot-project.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 2/2] pci: pcie_dw_rockchip: stop the port before the OS starts
Date: Thu, 10 Dec 2026 02:28:26 +0000
Message-ID: <20261210022826.1439274-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210022826.1439274-1-weihong.guan@gmail.com>
References: <20261210022826.1439274-1-weihong.guan@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once U-Boot has used an NVMe disk on an RK3588's PCIe 3 x4 port (a read
is enough, as in an extlinux boot from it), Linux can't bring the disk
up. After 128 s:

  nvme nvme0: pci function 0000:01:00.0
  nvme 0000:01:00.0: enabling device (0000 -> 0002)
  nvme nvme0: Device not ready; aborting initialisation, CSTS=0x0
  nvme 0000:01:00.0: error -ENODEV: probe failed

and with the root file system on the disk the boot never completes.
Linux resets the slot with #PERST, which this disk (PCI 1f03:1202, a
MAXIO MAP1202 controller, in a YourLand CodeBook laptop) doesn't come
out of once U-Boot has run it; shutting the controller down first
doesn't help. It does come up from power-off, as when U-Boot hasn't
touched the port.

Add a remove method, run before the OS starts (DM_FLAG_OS_PREPARE):
hold #PERST, gate the clocks, assert the resets, power the PHY off and
switch the slot's supply off, so the OS starts the device from
power-on. The NVMe below is removed first, so it is shut down while
still powered.

The supply goes through regulator_set_enable_if_allowed(): a
regulator-always-on rail, or one in use by another device, stays on,
and the port is then only held in reset.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/pci/pcie_dw_rockchip.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/pci/pcie_dw_rockchip.c b/drivers/pci/pcie_dw_rockchip.c
index 61117fa9..cc58c6b0 100644
--- a/drivers/pci/pcie_dw_rockchip.c
+++ b/drivers/pci/pcie_dw_rockchip.c
@@ -483,6 +483,33 @@ rockchip_pcie_probe_err_init_port:
 	return ret;
 }
 
+/**
+ * rockchip_pcie_remove() - Stop the port before the OS takes over
+ *
+ * @dev: A pointer to the device being operated on
+ *
+ * Hold the slot in reset (#PERST) and switch its power off, so that the
+ * OS starts the device from power-on, as when U-Boot hasn't used it:
+ * an NVMe left by U-Boot may not come out of a #PERST reset alone.
+ *
+ * Return: 0
+ */
+static int rockchip_pcie_remove(struct udevice *dev)
+{
+	struct rk_pcie *priv = dev_get_priv(dev);
+
+	if (dm_gpio_is_valid(&priv->rst_gpio))
+		dm_gpio_set_value(&priv->rst_gpio, 0);
+
+	clk_disable_bulk(&priv->clks);
+	reset_assert_bulk(&priv->rsts);
+	generic_phy_power_off(&priv->phy);
+	generic_phy_exit(&priv->phy);
+	regulator_set_enable_if_allowed(priv->vpcie3v3, false);
+
+	return 0;
+}
+
 static const struct dm_pci_ops rockchip_pcie_ops = {
 	.read_config	= pcie_dw_read_config,
 	.write_config	= pcie_dw_write_config,
@@ -500,5 +527,7 @@ U_BOOT_DRIVER(rockchip_dw_pcie) = {
 	.of_match		= rockchip_pcie_ids,
 	.ops			= &rockchip_pcie_ops,
 	.probe			= rockchip_pcie_probe,
+	.remove			= rockchip_pcie_remove,
 	.priv_auto		= sizeof(struct rk_pcie),
+	.flags			= DM_FLAG_OS_PREPARE,
 };
-- 
2.47.3

