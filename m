Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC74606A338
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FVZgVw47;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HphaK4Q4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A9008202B;
	Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6dCyTfz87FRb; Thu, 10 Dec 2026 23:09:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A5CDB81FE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944175;
	b=c4EuOxUn+Xyrm5R6u6XL9aiKAfpkLY/u7XWbynK56i9MqbVOKAcrJlC3tKirmi3d74S0
	 Coa9rDHue61RuRGVHfybIjzH5oTVoLEwkjOBNcWx66VTqZsbHrRG+K6sHSTv6/4FfBJb7
	 JD9ZSl1wFUt5hUNX/tKOS05M/uAiux6g77jSE6xD5Ge7OWhUy9S/WViVl5Vg8pDLFOD7Y
	 pVU6sCmCxWnwYtXcZLuGagO8ljGF+aba/fQy1sVTBjc5Mg2fXZk02k3j+e1Gui3hO0XtB
	 7RhxTKzp9wLKPtyFfVPfDmqvAwVQIl7L4BJj1MT0V4ngw+zs5ot0/jL0YYP7PrQgN3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
	b=BVUrFzq1mZ9oG+LHtHJ3rqfFEK2Aa2pQXLl+hRxXwXgL+LFkLS1WW9UldXAEwjkNPhni
	 EY0DllhHLUQomCL+fL3fQt/PpuRs2WE56pkEhd2hA21UEZXdft/P3Cbrns6mVO7s4ds3L
	 r+sC1i1gnKlQhIHIgTpiyByHme9SQ46nV/H0hH0WnlC2h8v60Qan/Fdh5vbpaJf79dnyB
	 3CT5CUnG83f4Z77F4XPZ4Yif+zoEPfHajNiEHD0q/hRMhR0ka3v23L6QEc6i8stY75lCf
	 hbDZH8XH0kDurQ3FqijWQmPk8WfEXvktAfAO3cR8lMsgIE9dJJdqE2s1S5ShlN0KpCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HphaK4Q4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944175;
	bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FVZgVw47Z7X0sv5yEVGIe4GlTwxoukErpAlwQZ2/L5+4H59p4T5ZCvi/gkXOy0I9S
	 9yuFkFqU5mdy4nX8AiITltHD1iFpBjl9H3oRefqPPlIsj1Bt9W5Dbdgt4X5zt9bWsz
	 Rw20alT3kTvo9aa/kqNSamhIkGEPXMXscUctrSl79F0teEqPjWcygRw54+W3fYWLJF
	 RYHVg/F4/9cZaddW6E4sKopCGEbYDNZu1VBRd5pT5aDpxAJahu/SF1Hv9yrRXvSGVa
	 yc0ZBHBiSfUfZuOW4rub5Fw4Xn9Ona/UiRP+DQlcDZhLejhPMTjRMD/odbcuexnjpf
	 Tao9I0xln88DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5CDB81FE5;
	Thu, 10 Dec 2026 23:09:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 34ECD364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 22D5181E69
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Zr8BTJSyz3D for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C69A881E8D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HphaK4Q4
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C69A881E8D
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:23 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71ad1db7e31so86270eaf.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944162; x=1797548962;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
 b=HphaK4Q4RuNp70UKiIP5xYWlMpsJr7ALUwMvnuUOBydMW3nPrPF/21k9tOjERW4fP1
 V27FhEs5glczKJip6ximgm8r/FII0ICV398oTZscF1qkCMwNriqrpOxaHykUfDl+75/U
 HLsv9I20gjDUQuptSKj8bcipKFfNpUGnnMDY3HTrAPwhbIPOCA55jo83uZaNdWe8AxoY
 6u9yDewsYC14kBGmaRfUZgQLYMrmcFrf72Zlx3vdnRrTLxo4ZYupk4vL52IVbh9xPQL8
 0+wZCsKVoCOJD2py0m+exfQ8tkIycGcKFm902ob96meaOXEijQ+UkWB7+AWpkG+iNlR4
 iwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944162; x=1797548962;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
 b=KOaocSGJtkmjzdLPSpY6QNHFUebm69C6s5pKgA7QejcOuY4II1BhJsg+gs2cUDekP6
 Lcg1uK3u2eCURNfNrTfkzj5HrlUBeCbS5cXP8Zw40qPuuc3AHWFv+q4sIFVZQXMMNN33
 XYx/aO4Hfv662/NBRr+hXajD6Qavs/1mVg3Wtwsk3RYF/+5RD4Jbu9Gn65nvETnVjuQ4
 039oKduemFasvtqj3ConV8vy5t76QQw8afuZbnYxfYta3QCy/oU6QEtIUA3Nne5HyCGW
 /TU3uh9XZ/9tcy/Trc7r+JsYKdd/Oo9Kb0jzy3bDVquuPYfPge5QuyBYlYl62kBDHoFE
 eX4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGwmP+nB9FrWoffLoQGhNuYmwz6Bk4XVV3D+i6a5EId7CzdifgPJ06eAcaU75ryzAF/N2hw2P4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHU5YiO1i/DKRVFqY8oLbDHyiZ8Ss2YMZw3tvrD1UITUOATvl+5
 wrdsvhCeX6U8JQ1EUn23Ge6cvnmfKrPF1KyK4HKyeCTWOa7scmyzZlUD
X-Gm-Gg: AZFdTZefQsH1PpjYJZ9aK7c+T2HiLEGvOcIspG8so5fl5efZZvzdIL2Pz5JQL1b+2M1
 nj25rnkJNiXvBBk58yYJ2dYuzpadfxagH04JvQEKIMSx53pAqx+pCDv9SdW2QX59eA7oD+hYv2B
 f16RHWG8lDFq7EpATcWBZR6wBgnxIKWdIvDqszFWjZ7l7EnvtsvxTZAiG+ikcxV3Fp+bfWNleKi
 0e6g7nmT7hNTLdsfQPrVEYqDGqEVsIQD03Xp8w+lUbXdsIqxAqIIB/zeI8heAX9FU5qCPfThqp8
 1rRrVuNmpDO3oSEt6gcsBS7p6yKX+wLPzxRuZ+hr1O7rrR2VLpXPSvBnR8rwGfxnVopkmC58jv9
 uXYAVKCpebN9h+Z73RCHUF2Nb5l/zdLRXRfJJ5oeaF/2ghLd0K0ws+6JyDodTsR+CxSMik1jynA
 QblRoNlnhF+JV5GSB8dgtM1yXIojRGA3bOK/VbXQd1HL1TpkgOySPv54jzxdIboN1k3oWSVlMh5
 paz9xxQbHtBDo8a1JuIJUsKfgGTWe/omTsR2hN6QVYkcb0sN+fqPefLggsBBqG8NM8zX6jgoa4G
 Xz89J41eX7VXt/HYjzmsw88GOu2F7LZ6DthtfUwcwGqu7UYX0IqcnAl519GKslRJSuM88nDONQ/
 W7KSza57yMlySyRLXdaJ9bSvp8NjvfqRdwDMQ2OlqBXsVv3ysEFDe5ydKpj3IfFDiT6/nICOm+m
 o/lEUNSW/nOyBEn7bBxd3Eyb/zi96e/qjwNF5ymUVUxtMojmv0J63OFZhLedmyNhyTg1z+burFl
 gY=
X-Received: by 2002:a05:6808:13c1:b0:4b8:4703:db97 with SMTP id
 5614622812f47-57fc946a8c5mr396513b6e.32.1796944162402; 
 Thu, 10 Dec 2026 15:09:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:10 -0700
Subject: [PATCH v2 08/29] mtd: nand: sunxi: pack one byte per address cycle
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-8-d1da81f81c67@gmail.com>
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

A column or row argument can contain bits above the byte being sent.
Mask each cycle to eight bits before placing it in the address register
so those bits cannot change a neighbouring cycle.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 1c70623f31c..f5795ddca5d 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -533,7 +533,7 @@ static void sunxi_nfc_cmd_ctrl(struct mtd_info *mtd, int dat,
 			return;
 		}
 		sunxi_nand->addr[sunxi_nand->addr_cycles / 4] |=
-				dat << ((sunxi_nand->addr_cycles % 4) * 8);
+				(u32)(u8)dat << ((sunxi_nand->addr_cycles % 4) * 8);
 		sunxi_nand->addr_cycles++;
 	}
 }

-- 
2.53.0

