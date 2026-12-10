Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C1E606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JOJ0qymN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooPVuPOO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A35D9820FC;
	Thu, 10 Dec 2026 23:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AEPuPsMdC37A; Thu, 10 Dec 2026 23:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 14B3782102
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944216;
	b=hJWXKY3Gk1iUS25i636j/OsQC0N5UI7Vv0aEcn33gUTpea+iPWtSgP17IxrfzrZZ2e68
	 K3rbejEizpHwVh6I4BQ9qHhpvo/FkLRKsjdNA9qX7z8Rr/HbhnZ8+qotSD9xp2LSMo9Ou
	 DkIuaveBrjGD/ixo+uy/hM8C3xDFmTLFLT/l7ctjcobrjz4lBBPvR4EUqeD94cT/W7cpm
	 kb0UJrmiK27btPJBYZS9N4k0CtvnRl7vnE0Dw2LR6qVx5KGYV/aizOBbWfZjwB9LS9PhX
	 13U0XjyU3QlB/TShRYA5BT9SWynrZ0UrUa+qzXuD6N5Zl3KGhJa3SHyZ3OgROOp8Hjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
	b=JT3iVSOjz1Vhda7sNYSvL82ouNl2Ca4Fj9x+LM2Ni3f0GYM38DpsSYoUvUmAcLWdf0v5
	 wkc/vIUu1ql7Hc9Yds3dS5mYzoLYnNcwv/Ld2W93bBElpmj8/H9OZk/yAFasaiZIjjkXx
	 A9sEsEnk2GmCCQRhDDsDavfRuLgP9dXFXsT+c8EKidCUJVlLRSA/6j+jEzIQTNBu34JkB
	 HBWrRl6r7ADGQRGCeWAk2qkuKFgHmF7setFLWG2PkuJdHtrgz6JJbXx6H/s1SokbduDBZ
	 8kUMZFktqoShKSpr95C/4edkLb6GADCaq6pG/L81NXZ6nSTmtE82r7iyHwxZTMvkG0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944216;
	bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JOJ0qymNoLL+YWyERH/d+GrFrfJMsjfqgs6hgeEtd7hVwDk2mbWts4M1P5DLPW8OT
	 0G6ALo2s68VBIpSOKdRYEVxxPCuCtt1naD/pJnTuJztcLs7VxpTOdYoSM8clT+VGOR
	 Ee9Q2K1N99/iXTfCLominMZCRd/LmQiCIeiWf5QFYC1ofgHu+t/WHB1nwBclj3cRa1
	 tnjol+0a5yx9cxi02I51Z4L9KwwNgGIa+6KMk6GILdvQnJGQbl8rTK9zV2cfeWhk/7
	 3/a/OTEfVyYMXLU+S9AX285ILu+ex0R0dQO2KFuSLg5E6LLjl3mgFhD7S8Lb+MMPO8
	 /GKThuT7ogSAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 14B3782102;
	Thu, 10 Dec 2026 23:10:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E11DC317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E76760B98
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gGRgfylktElr for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4F3E60B7B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ooPVuPOO
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A4F3E60B7B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:50 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-483a66818edso105419fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944189; x=1797548989;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
 b=ooPVuPOOKQ9vmFBkUM/RVIejayrOX/Hs9hvIrqQ4mb5VNLbemcXPgi7k9FuRuokBvE
 JVxU51nQMtT+nOadl8UamMiS6Frhtr1ZUj49e4no1/IVxkUhOuvZDBpQWavbcOq/QG//
 jQ+fv3rVTvRLMuLMuQJt/mMQ/H2MHpdXMa3mFR6J6ilRWEsTCkcysm7aLm6dR2Sf7ctP
 hcQBpCPLorp4bsVF/o2V0nbuHgFV0ZO1M91Uh2VaU7jJ7CBR8UUa8dBJnoXVRqtXg3Jv
 Li/62LWWF922k6ltmtdfqUJNHmt7VchqvTRwfmwucj5ilA3tSPwN4X3pp1GmLUuxsGSu
 1Jwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944189; x=1797548989;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
 b=fFjlZvU/PgNeQewMo60Xj0lZSfBxonBitO0r1vLBFUbh1jdacuMTnmjWi+c8PT1+T+
 WlpM5t7iO6tD7emZ/wYGdb95t+HoGi7NKhrdn4m/LLGiQTzmFt+NYEMBEUlnx7BHFDnF
 ztyTFKo5d1VUj9yT8earG6zr5ZV6rYyIkVfZiunBN0UeKkmZCg0vwBkPirrMAEZSmXX9
 zTZP4yb7S4eeqS13cHx3UcwG18LPqaK+bjir1wDr72dO27ZrKKoTj5NZW+XTECnQ2Mdd
 6h6tHUp6ia8dKaEtIKvQk9TO3qf32mDmdZE412aBaTE4yVLfTQbGGR9v4jNxhWi29uFY
 0MQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHVyE8RFJg4bsb8W6F0nOMqr4Ak0Vwypap9ZLDuaVJaWjTTxsMUSGotelzSZwU3kWcLZ8QB9Gw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHHMLtggRaWVW5wdZtZlOFhXfEL+BNls1+ZSdP+hItGuJr0SX4B
 BS6d4g28G6p/VO/oieNtj98bllJJpSg2EQEmpOoosfIX3/ex6z853oBH
X-Gm-Gg: AZFdTZfg5cvnLcGC4MfOUVpZ0VcjIrgPkVyE1ObH4pSekvIJXm9zEdTArsBJcxGbBeC
 OvBqmOQ6H9P1GNHJxfTPVhv6DtgPRq3DySwTX56yH4wSG8N23IiQIzJ3SbI1MqbAy7IRAh+Hsl1
 BP4B0IvG/5LXLgeoQaZRYAuzmlGR66e56ZRaSKxi/PUIgEVhCZ9ikXmwfgBnUy+ZHEuQiCqmtrx
 Ynky2+x21C4A440M2YJb6zODv4AbhfQEfzv/tcB+3Urnro1lxd4Typ7lTl2E11vE+bmu1kxd41r
 uDO07WRB9vFrhkFDGl9a/45QqbBS27sUHHAQ5kcocdTSnoruvY0FIVedhGeP8NRt8TAxG3zJ8ek
 rAq+oKBINvMO6M3Oi3Eu/1vLvWQ4WUkdmWgtOADnyIg3PzBdOvcowexjGm/B6Sfg3UPvTWi1ccP
 +Ewba5AlLreyACoNsclgCw6XxnD8MdAAndv/MYeTTLn2wvDEVfUBNyQy9RPRa7VxY8Rh/yp4OP8
 JH5K7kHSkfOlI3lMfLCi8V5gr80kO11ZfVkLc8/VX+EeJXBj6TLgR8O04h6YtJ4rGNIENduxfJE
 dqxF5uaWv3MLNge2SmgAIoExvGO4HZQndTacbWBn0j/AEBM+i3b27ZVuI3h8VMYMixShK5KJoQP
 I7JCCtICQmvgmuECKS96iIf3lQlqMuofPuMxtAGZX0KqAkaBhsmzQOnboySsos11PI7DGbHaeH+
 Ulb+mTc4sy3LqxR4m6sqracjjFeVymQGW+5+Gjs8Us0Dxzv3PQgLO/FBnb4ZylHjuQWGQEVYl+1
 tM=
X-Received: by 2002:a05:6808:660d:b0:574:c5e0:3d27 with SMTP id
 5614622812f47-57fc61327a3mr899046b6e.44.1796944189473; 
 Thu, 10 Dec 2026 15:09:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:30 -0700
Subject: [PATCH v2 28/29] mtd: nand: sunxi: advertise subpage reads with
 the ECC callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-28-d1da81f81c67@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An unaligned data read can call a NULL read_subpage callback when the
controller uses syndrome ECC or no ECC. The driver sets the capability
for every chip, but only installs its subpage reader in hardware ECC
mode.

Set NAND_SUBPAGE_READ alongside that reader. Other modes use the
full-page fallback unless the NAND core provides a subpage reader
itself.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 63e15265f13..89713864512 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1943,6 +1943,7 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->write_oob_raw = sunxi_nfc_write_oob_raw;
 	ecc->read_subpage = sunxi_nfc_hw_ecc_read_subpage;
 	ecc->write_subpage = sunxi_nfc_hw_ecc_write_subpage;
+	nand->options |= NAND_SUBPAGE_READ;
 	layout = ecc->layout;
 	nsectors = mtd->writesize / ecc->size;
 
@@ -2213,8 +2214,6 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	if (nand->options & NAND_NEED_SCRAMBLING)
 		nand->options |= NAND_NO_SUBPAGE_WRITE;
 
-	nand->options |= NAND_SUBPAGE_READ;
-
 	ret = sunxi_nand_chip_init_timings(nfc, chip);
 	if (ret) {
 		dev_err(dev, "could not configure chip timings: %d\n", ret);

-- 
2.53.0

