Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B711606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUv87Ea8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGP4/nmD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCA9481FD6;
	Thu, 10 Dec 2026 23:09:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QYdmWKu3O-lL; Thu, 10 Dec 2026 23:09:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2FC782030
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944199;
	b=faGEc+zXRxFBV06b/MjgitZeXu+pKvdpbfpXq+xXzCz2WsOYDtkjkjt8b53NDcEt9nzs
	 DaCWc9pFWdBJoNRMQKPL4/3TWt/RtyGLTcRl8v/xAbuMy/bU9VGllZPJR0477duIHf3II
	 IU9qu1NUZuARg3+a1nGOw1erO+4KtFF0V9VaEIlpAbWcxjXprP+xV7y59P16EHViDpxSC
	 YLlhafMS7lGDugwtfdodlcfN3qFJYKSxtzsKynmiBdmFqnsjLYZ1epqZBOXnKUPs8ycA9
	 69Mg8oV1FVLngKI+0xgjEVQcye07DVKBdOX4CCdz4mhbFQddbLfkxsztv/gHVi4HdsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944199;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
	b=GomjLD44GT03tJF3a5xoi7v2Ocj6eXo1GoYQ5OMdEcfNfQxf5Vl0cwpOJ6jbvFZOLWup
	 Gkuz1xeDt0xCW6o69AM56IQdlbhqnjgoB4I5Kg6xHGpT1+TJHq3qJca83G7H/I2LBZ9Hv
	 AHMhiHR5cmBdTOUxcxlA6LRUva2MPOaD1e4h3lcTZ9y/Y9CoCkQ+SIIh/FjWqrujW4nmV
	 P0uP6vD9JJD4+vdRXySSKfl48RIARYFqKKAe+Kw+kdMpTYu0tStkCWkv4/cgCcTGopN1L
	 7AsHM5smZ2mHY8YDtTtCPowDlllb/4r9sGHXBFBxovT43ImGzsP+TknXXqE5Y/CMoFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944199;
	bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUv87Ea8l70P3K/ZNVKs2A+yRbbxE9FWRpYwC6kBz3TqsDhr8o9u0CXBKrD7E5eJW
	 QvA9q31n95ilo8sO9xnjOHFrrjBCv9y2QQrLfcXoUcfI8VSxR+TEsHUBeWxvCBKqyn
	 1in1a8br7JSO1X/oOyMQ6c4QD2cJj/TnZiBwV29p8+J0Yi5VUifNiOieynVteZDYge
	 qI/3c3QpdMVs2xl66asTRfdxQSJcsiBI9HxdgqijynU/hS5O87xDcZufGuivcBNZAZ
	 2whnRmmcqizYINsUYcrrbH01T3Z1L42B+/g2UlB2MsopvjIYvnVeiSYhc+O1FQEcM7
	 09EowOMO6vJCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2FC782030;
	Thu, 10 Dec 2026 23:09:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ED56E778
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CAB8560B9F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VZMI00n1QJGK for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E971960BA1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cGP4/nmD
Received: from mail-oi1-x232.google.com (mail-oi1-x232.google.com
 [IPv6:2607:f8b0:4864:20::232])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E971960BA1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso54264b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944176; x=1797548976;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
 b=cGP4/nmDa2ARm2bZ+YVA4dfKzSuJAbgahI/Jar35B7mj3wA+0nXk8l1ECV0xfOMJQ/
 3gpcaa4fd6PZVLKAazIzErPr1Yza6A1kZFjsHvO/jtAh+4z8MYEwzX76UbO5io58ksua
 1dvzGPfZ1+wlXQ5u7+LIyt1rFQPonVgRETYOFiRqYYLCAjCQC5X/OBdmvlXAHkA8KOgv
 ZjTIUA9VgwYluveSIq09PjHbgzWoyho7OV4+WDV6s76oXLCFhqgsJE0/10Nrfd4xGHPv
 KFJvAe2wYYYPo/F75dg/6oduAFV+dYIC3ZilyOZ9sjEd1QGHvbZhLRZ5QWB9cRYXDkIQ
 vYRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944176; x=1797548976;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gK/U+/d+7Zfi86UI7WGjHY4tnyTUWJKnDd2oS4YSESk=;
 b=dGeijyTzi3bTafbKja5MJ3JSIjaD/kNuS5i5SgWG6C9kwXY1Rwo4u/wMnIVV787MsU
 PLq6VmPXQbL74iqqu+F2oXcws71Kvkz72gh76GHRgYPARbI50lNqt1bhF38tjoqvHFLy
 x4FHZAaSRxx74r0KBk097bHFt0DXQapZ7YPHdMFg1Bhi/R0pRrLpNK0HpPnheKP2durs
 /sj2ghdiIWUome5RtdsFbLzGJafioS0QYntG5OBmxjAKl5sYyVfnPJSpau8TaKak8BbJ
 OD4YfVatEws8Mhwj8I3woQbypZ8LhAoY1T8I4EnTMvN+tgl0NE619ZFcSXmIZt5JVJTz
 dZKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFvVYxkBHqqsDl/yvZNByQvzVSHRBbMDTzRymwxkro2gXOM2qFkc6cqi1cftyHVJKjRXnYJopU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH5fpq63cypCtgpBG7nHw/n7xHxZ0sgfowf/ZR1jot+tq+skMDt
 TQ18fb3xaCz7DY70VuJ0Z3SgqzytcHlm8FWEGlYwK6nNy0Ii+IlZEvT6
X-Gm-Gg: AZFdTZeDkr676jcbSyxUBbqEnqLuWLctOEBvV9ejQC3dH0zYIpFRWxI+7KLQ7FJXTXs
 3Rc9/lSHPFDdGIygfKwsTvYhXath2v0SD5QUYN/lvbANun7evhZCYcQ8IufUdLYLOX0lTIY3jDx
 sDNDjc9fzV3JZjndsH5GTzFsa4zGQuGdf1ndA7E+ElES7DUAHYXv2DDGxr2a6omtQ/qv4n1nOGs
 N2zdKR5JwMnYM9bvcUv+d5yX0zgF7VQoECKv5Dyl82x4Il3TUjpXDf/cH9RQf6mxCA5WXRHpuOt
 B0zvE+nMg/eRImOj/amRrISlyU3yew1sdOX2TY4qOzNATJ1TlxqOP5DSD6ne4COs5qLuzpkVTSB
 hrC8zfJko8gZWvhsPhCwxHxJCLW0BntFjNVCNUHBxXSWl2mmPC/MQUjlhZxjxDYMSdx3jFZ52+b
 z443pLqaERFPmdlqR6Czc95I5A0JRu6ZTtOD3cAjBW3tt/KPwFPNti4oNGlrZ68isqNTWiJ4zFa
 OI72/+6qLCrNx0V/Zptzs4bHzJ+w2MTckPoGNCVdf6yL7CKlufeByuddTVVAVmDH79qkigTgGfd
 68Og3ormjhLYc4bKpIuGKhePpIhyd0dBVjB9YIReQN8KZSa3ywCFZzaKxju2Ufq4flycW7gQe//
 9YTPdhsGqWtbKCh1coNk7yEnahMj7K4g2tqWFja6wyjbIA+wTxksnYClzFqfXPYVvOhp0yT9PwL
 VEMeF0fLHuaw/HrzVR4NEsXvQeoaKnqF5ZyUkaWougJTvCwQhtI5oemAN4d8r19NPPTFJ1v4zV6
 Z0=
X-Received: by 2002:a05:6808:2391:b0:571:76cb:b4d7 with SMTP id
 5614622812f47-57fc9595295mr304041b6e.44.1796944176481; 
 Thu, 10 Dec 2026 15:09:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:20 -0700
Subject: [PATCH v2 18/29] mtd: nand: sunxi: use the ECC page path for
 normal OOB access
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-18-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

An OOB-only read can return the physical spare bytes instead of the
corrected metadata returned by a combined data and OOB read. Likewise,
writing spare bytes directly does not generate their BCH parity.

Use the hardware-ECC page callbacks for normal OOB requests. Supply an
erased data buffer for OOB writes and confirm the program once, after
the page callback succeeds. Keep raw requests on the direct spare path.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 47 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index cc167e89c63..99fbd5c9a01 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1910,6 +1910,49 @@ static void sunxi_nand_hw_common_ecc_ctrl_cleanup(struct nand_ecc_ctrl *ecc)
 }
 #endif /* __UBOOT__ */
 
+static int sunxi_nfc_hw_ecc_read_oob(struct mtd_info *mtd, struct nand_chip *chip,
+				     int page)
+{
+	int ret;
+
+	ret = nand_read_page_op(chip, page, 0, NULL, 0);
+	if (ret)
+		return ret;
+
+	chip->pagebuf = -1;
+	return chip->ecc.read_page(mtd, chip, chip->buffers->databuf, 1, page);
+}
+
+static int sunxi_nfc_hw_ecc_write_oob(struct mtd_info *mtd, struct nand_chip *chip,
+				      int page)
+{
+	int ret;
+
+	chip->pagebuf = -1;
+	memset(chip->buffers->databuf, 0xff, mtd->writesize);
+	ret = nand_prog_page_begin_op(chip, page, 0, NULL, 0);
+	if (ret)
+		return ret;
+	ret = chip->ecc.write_page(mtd, chip, chip->buffers->databuf, 1, page);
+	if (ret)
+		return ret;
+
+	return nand_prog_page_end_op(chip);
+}
+
+static int sunxi_nfc_read_oob_raw(struct mtd_info *mtd, struct nand_chip *chip,
+				  int page)
+{
+	return nand_read_oob_op(chip, page, 0, chip->oob_poi, mtd->oobsize);
+}
+
+static int sunxi_nfc_write_oob_raw(struct mtd_info *mtd, struct nand_chip *chip,
+				   int page)
+{
+	return nand_prog_page_op(chip, page, mtd->writesize, chip->oob_poi,
+				 mtd->oobsize);
+}
+
 static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 				       struct nand_ecc_ctrl *ecc)
 {
@@ -1933,6 +1976,10 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 
 	ecc->read_page = sunxi_nfc_hw_ecc_read_page;
 	ecc->write_page = sunxi_nfc_hw_ecc_write_page;
+	ecc->read_oob = sunxi_nfc_hw_ecc_read_oob;
+	ecc->write_oob = sunxi_nfc_hw_ecc_write_oob;
+	ecc->read_oob_raw = sunxi_nfc_read_oob_raw;
+	ecc->write_oob_raw = sunxi_nfc_write_oob_raw;
 	ecc->read_subpage = sunxi_nfc_hw_ecc_read_subpage;
 	ecc->write_subpage = sunxi_nfc_hw_ecc_write_subpage;
 	layout = ecc->layout;

-- 
2.53.0

