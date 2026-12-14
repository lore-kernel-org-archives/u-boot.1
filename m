Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC24606A32C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vRiWeDr8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUVINnCX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3ADC0406E1;
	Mon, 14 Dec 2026 10:56:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ibUjBYR0zc6C; Mon, 14 Dec 2026 10:56:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 917F6406F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245766;
	b=VNYY+Gcpw4zkNNfr1LbSfMaUuqBDU5RIIPFQHdSMvCiHv3XSdzl4lbXaWcmhb/1FsngR
	 b1mvni3LvSPR/U6HIqPssMeyglNSNavdHw3SrxSlN0o+d8D5HRYUzLzTPl7LoXmtkAo85
	 IzenKkz81flmGNUumCVd7/7HU2J6fk4GyE7HCeOxPfecH0BZ5YURmUt99CkOsj7wfA0R2
	 xTIOfH1fB62WZrwjClhio70/vOMJPRsn4AXjvFIGtAxNf4hlv1IJcgFH1gB1wQLsu9QCW
	 3amn7rytQly1dgGdHVBw9EJXJXVUSTwF/wMt4CQzSWED3uCA2iDJj/zj2y9RuhP0wXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LTCqK++JRUXDpWPPWrxZKNv4f0104R19OKXzF5mA458=;
	b=jcVDXxiSphPFIGQvCQqViI5GEOlQLEUIqGotmqVtjk28bdSmuLGVEkzCIGMzw8GJ3uYm
	 5MBLIAvT7v4uDp9l2SjW3LdMUnqaIuHagB4nZwfGnogMrCP9bSnAjqdKAp2pGp2j2lVdw
	 t5WtNZcdOSE9NUuhfa5BCBqmB1vavTgAEudy74DWh1MmorglOTx97uZwy6ucgxsc8O3xx
	 OVklINCid9A8Mi4XBKqhoc0cBTO1wnVxJ49NT8V8evHDfR1QGtB54/tpRXrKZO5DBwxQl
	 59pCtGNc7JStGkpdr3MXp+8YF/FQrD8JI9rqlYegkycZrmrVioR0vtwVe3nFmPfyZMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUVINnCX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245766;
	bh=LTCqK++JRUXDpWPPWrxZKNv4f0104R19OKXzF5mA458=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vRiWeDr87CoKuDctP7XNry9CDlD+RQ+kn35YvVWU3ikWFYXVyd8AwurOqBINwdPsf
	 CvGI0GT53Cb2IwdfrvsAeBo9UsHbo1rJ1lqarorAWK1XVFpzLNEUwhrG796gT5zass
	 vm9PQ1QaQyXfyb77EQo0iwwHNday6HfsG9K+WayG+fkhQputKuebZ+8VePtNGCMg29
	 5n7eXebgTF+s+4EKTjhLZ2qQQi214Y9ZUkYL7hPAL6wBOVqoqst82szKxpRaA9hbAl
	 /riv8erHtwU/kvGXe3PT5wAvz63edn+TWxYA4/CSQF9ok14sINCfImeuM1kE9zNWu2
	 EL9NLBJFc82qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 917F6406F5;
	Mon, 14 Dec 2026 10:56:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E535BD3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B8E3840744
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nn6Se2I45c8q for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A76D940642
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DUVINnCX
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A76D940642
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:54 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1787923f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245753; x=1797850553;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LTCqK++JRUXDpWPPWrxZKNv4f0104R19OKXzF5mA458=;
 b=DUVINnCX1Wkg+H78HAcEXFNageUaqlVrV74GsitZSR8h5OpYFeke4CwsVlSfW3qYEf
 ED0YoHtJmHvI9fLYpP4p+FqiZr0aV9NwHEPRhYmELr2XwyNafDX3wkzepTohnj/vJxGG
 XmzV9ZJQ3foWgn9aItLu81dx0SPg7a8nCQI/X87JA1mnYUMU+hhFvTCKrhLBpaFm+NQP
 VMIluuFT6lirvsz+semlkdcHosId7I6yBNZv0EDTrP9f0SSnNNbQtt98MnaGJF1brgTL
 1OF/v8FQ4JulwNHU2WzZsQZuIHpPOR8NhWRsiBZueDWrDl0CL0zowkrlvVOrmhA8KilV
 Kb2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245753; x=1797850553;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LTCqK++JRUXDpWPPWrxZKNv4f0104R19OKXzF5mA458=;
 b=JlD74dWEbExgpWvvS/CR2zGMithzO5aQY6MuV1lR5msGxxh6l5DnQVuJ2pqzMeQ92M
 o9dVhmjOcdFxKldk6NkWeuprkKkBXWHOW7dmNvGqCY0IzdfZtfLeveOql6XcOIMmJT33
 8ma3XXB2t7zOaINXPKb4RcsatNK6KptkWUo0f0x1YWtbBbvk4aqWHBDsF78EsK5Ebd9l
 XZtSpSLImlV7+P7LrTBNwbycGR7GebZbztcsS1P1235xpMgZ8cmVE6LUBMX6MpuK36QL
 zzqyI9niCCAEWOYloxIrGa5mf/kfyn9nw6ZbuikOXmH2CFAESxFLpa4DOqELCPxW8wGv
 rSbg==
X-Forwarded-Encrypted: i=1;
 AL+hErG3UxWXpockZ8IkdotBoI8TmKpJJiV9UFD7ePJhKh2+iha0TIrBFzY3KOgTX3fKuMZTQGeofIg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFpUOeZE20mFivoOYVY1Rp18EVukDbiSaBpWbLJmyLSKMMBYRNw
 K0WGIikB4vV/UrgBZuQl8yUyt8j0xbD3584REZZvxK8uYgTBAXelhMLs
X-Gm-Gg: AZFdTZfNRITf0LF1fx0YVdw7PEQECDuxnpxYmstSUGm8HslMcOq1CMW4SmIQcZ4i+AL
 EPUUP4cti0w1HvOEfiXjiWilyJsdv6XUvVJvkXI3Z5ZkIVg5RGRbi3klYLQN6WGZjcixHvt1ofQ
 wi2hJ94EyZd6wKk/gQKaBnVJ7R9u0/m+pxdAB/qGoKzGh+ACkZd+6lHKzyJnfNcJtLldRV1+z+1
 w7vd4rq3kOJ2duuxLaYyP/h8OMBAu6r6J/gwb0wK2pITv3iyJFjQCQ9U/pRfDw8H7+jCXWUXzTb
 bvmFfP8Uuow30qaglIWzulyjocuccURgpXNbFFYKA5wGIUOagNn8glmwNI0bFSpZYS6OBVKH1ZL
 7K05eB7JwO5RzIyycvQ0Jt6KzvncYGnN02dMgwi2OYBFekB/zkrjPKlVTtz8fJms8uMyhQU5FxK
 BgcY7Q8lHDgXXUvgm+SDrA9gN2F7l0GmIER6RQVBxEoR/fZ7ZXflITGUf/Jg6u3Lfw6cU29mKxw
 fwyZZkUA3oHnD87y5RDBAMlNCO0TmlUbmGO76NWK+miAmwAPWu/YXgaNYxFLTw+HLgc4tF+QTs7
 3HI9R3kqTzhgHgPA4GVJP6Ht1WwfFBKlE3wacoWWUS63nq7Zz7M1LH2d
X-Received: by 2002:a5d:6f0e:0:b0:4de:5621:7b9a with SMTP id
 ffacd0b85a97d-4e4e62ef450mr12147626f8f.50.1797245752763; 
 Mon, 14 Dec 2026 02:55:52 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:52 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v4 8/9] usb: ehci-vf: enable the controller clock
Date: Mon, 14 Dec 2026 11:55:41 +0100
Message-ID: <20261214105542.2553543-9-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214105542.2553543-1-mehmet.fide@gmail.com>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The controller clock is on only because the board code ungates it.
Enable it in the driver, before the controller is touched.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
---
 drivers/usb/host/ehci-vf.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/ehci-vf.c b/drivers/usb/host/ehci-vf.c
index c82ce137ba2..b979875764b 100644
--- a/drivers/usb/host/ehci-vf.c
+++ b/drivers/usb/host/ehci-vf.c
@@ -43,6 +43,7 @@ struct ehci_vf_priv_data {
 	void __iomem *misc_addr;
 	struct udevice *dev;
 	struct udevice *vbus_supply;
+	struct clk core_clk;
 	struct clk phy_clk;
 };
 
@@ -141,6 +142,10 @@ static int vf_usb_of_to_plat(struct udevice *dev)
 	if (ret)
 		return ret;
 
+	ret = clk_get_by_index(dev, 0, &priv->core_clk);
+	if (ret)
+		return ret;
+
 	priv->ehci = dev_read_addr_ptr(dev);
 	priv->dr_mode = usb_get_dr_mode(dev_ofnode(dev));
 	/* Handle legacy DTs without dr_mode property, fall back to host */
@@ -234,10 +239,14 @@ static int ehci_usb_probe(struct udevice *dev)
 		}
 	}
 
-	ret = clk_enable(&priv->phy_clk);
+	ret = clk_enable(&priv->core_clk);
 	if (ret)
 		goto err_gpio;
 
+	ret = clk_enable(&priv->phy_clk);
+	if (ret)
+		goto err_clk;
+
 	ehci_vf_common_init(priv);
 
 	if (priv->init_type != plat->init_type) {
@@ -265,6 +274,8 @@ static int ehci_usb_probe(struct udevice *dev)
 
 err_phy_clk:
 	clk_disable(&priv->phy_clk);
+err_clk:
+	clk_disable(&priv->core_clk);
 err_gpio:
 	if (dm_gpio_is_valid(&priv->cdet_gpio))
 		dm_gpio_free(dev, &priv->cdet_gpio);
@@ -289,6 +300,7 @@ static int ehci_usb_remove(struct udevice *dev)
 	ehci_deregister(dev);
 
 	clk_disable(&priv->phy_clk);
+	clk_disable(&priv->core_clk);
 
 	return 0;
 }
-- 
2.56.0

