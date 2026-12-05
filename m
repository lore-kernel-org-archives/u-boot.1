Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B428B606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oGf902wB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HULAMhrp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6221581F3B;
	Sat,  5 Dec 2026 15:58:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JfIMMFEATNVb; Sat,  5 Dec 2026 15:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 020FA81ECC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486319;
	b=NhffZzymHrK3mznKzc7zfToR3pS/GQw+c+fSvnwbvWgOy+mOcYPFmXRlXbDbEnuBuDKE
	 lSHp09WwrH1TxP4CVtvrZddNEFzjBUaRZ5Vz8jEPoIygljRWLUnEJmT4PaTD/KbPz4Ed0
	 Gu668dywMYbtZL+7T2rFO0C7S4cviJZ+rg/XIEs2bQSlsFAI6qycqo2fi003MX7APLpjQ
	 YjeqfQJTRy8TWo16z652WB+yazoBXP4n/yykFTQQ9L4xCR9P7lYYikpbPdq8fgX6RIZcB
	 CdXPyMJGud7xtKvTugG+rAQ18mbHS7LG++1+xtarps9bS4nq0NyFeio/8HXcpJY0ZVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Wn2Mb+CfTzDCaPE6JpiK40caATbJDnXrHQvAiaVJMo0=;
	b=YOJbTsowKahAFzIn++ZQUJYFj3G/1lBsuxYI6mE6P5EbYriZIN4XvjoqrKxpfcViObxU
	 9qknT+IQxEB+cLOWfuVCEHYURCA7QqyUREkXkvsEIpvpT923xmUpHofKlpGtyqPFJWr5L
	 aEv6EoXwGLupVJgPWv1/66F4cX+aGORZk83noZvr41CobF/ISMMDEpBtALoXdkHeRuxqd
	 mMYBdDaBArJR3q2HCktoSdEhtYCZ4DiJPp+TAyBHXbvGLyeUP+bGZCF1IPkfFRi9OVlC2
	 6zyXH5xuELRzdC3BHcD8jygILVF+a/Kk2umId8sZ/BdFUfThE+92/Jt0z87fdPFJdHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486319;
	bh=Wn2Mb+CfTzDCaPE6JpiK40caATbJDnXrHQvAiaVJMo0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oGf902wBXm2Q7tpjXRBVPXYZXWIwAiLS4WgrN58liIrIbyNQI5iCXk9OdgdIiOUWD
	 3GY98FsG5O1q6dSqQgizTpUUxW2BPzWjRevyPjwvdNKZnKqhTZyjsow4iI7vIa0P4q
	 C6eeZwmK8g17VlAZMnp4GTHMURl1onZpJyfoiqmr3C+JQlK8T6EOMVPBmWHB8BIz92
	 EgMQhk5TXDFD/z7p3e3uyx2EsHsEAshqRb7rReFFOcXf4vbLVpzujFwS7a3Pj28kEI
	 YTghJJWxrbA8jVvpgSudptPxq/VDnCximNnxUI41KhXV7gY4izYjpj8YgN1fWUPhI2
	 a932cmCxtfQZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 020FA81ECC;
	Sat,  5 Dec 2026 15:58:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 844159BA
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7624640E06
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0obeu3TdV_O5 for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8693640DC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HULAMhrp
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8693640DC9
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:18 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1041634f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465717; x=1797070517;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wn2Mb+CfTzDCaPE6JpiK40caATbJDnXrHQvAiaVJMo0=;
 b=HULAMhrpM1mOJHOEqYvkAMQCUqvfbLmKHCBsK95NQZdAOdKXnVaVfTVCGg7lIqgT3/
 bn0sdAwkJoOU0kh6HjpopsYKLGcltuWlKElvjOrsZ3jyT6+AJd/SqwA+1Any68QKy7nA
 GLn6KQUqRFARlWRAsOdmqN8bN+PifxNwrZhtNMmc9v+AgUe/C7aaofYBp7q8VQvKR50I
 xmpKaV2ShHF8Qa7JK3IcWm2XNXYTphNJ0MUHjEXA53b9G12VQqO4ck25u0a2HBoza1HY
 HJkJQhX7My3j1FOshytgpg5aFMAzFE1z6C8+K25qeNpkqkic8pNyqZuyQ3FuKYzGgBZZ
 hc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465717; x=1797070517;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wn2Mb+CfTzDCaPE6JpiK40caATbJDnXrHQvAiaVJMo0=;
 b=UUIHoVQe92rVE9leFiJBFawnSfH8LgGAmNk739HEEhbmmCi+gL2MEu0Lkn8Uyf8UbX
 vKHdI/s4unr6Yg3YfCkAynaG0sv566Dv5UBs873goMv920Zp1kxy4cRX8i+z1XvjC8K1
 QsEikoJvXhDSF0ZoowdsdKTuC9sxwz+qjB5rz0sDe9QrymagVYFbNX8Uov/Z1xXZfWe0
 nIH7GsaNIvqYYw11ck/4JBYeM9hAyeDbkKZbrdRxP4QfLLYuwAy/AsGTRqltwXBvMN3H
 6pFpLrZsxoOcLl1pqlPXYNCG58AKWMjSk0AewGNzHeb/e4Kip+bp0Yy3KbSxV2T7NC6A
 tR0w==
X-Gm-Message-State: AB4q+uG2zPFYvGUrq2tU0VOM+b711DD0k1bmENZOx2bhttQkDkbvsl9z
 o7Mp4uxzkAE9lrYrqrU4SH63wxfn0JA0I+4LTkFXHifaN3HzPQL9zJMD
X-Gm-Gg: AZFdTZeZRBeLkX3Cqprd7z9JDgSpsLjk5SrILOgh6Qp4l62LOipZZcWm07u+AHNjSa4
 mgz+qXSOtypNZZ+azHuh2IkUdcyLTeozoyWabY7kjrVdcyvsrHq93pBRyAMXffmrvLVYLodsBmu
 YIswyq8f0MV/X3+I0ZqF1IX1Z1OEZxJZO0Y6Hne0IX8ksQDbjk7zIbQ0lTkiP0BWm2Aq5vb8RYY
 RA+lq+98glERaUmQ+4VwzgV1zagO9+rbaki9i0vIh4x+PmQ4fs9ZNJuxMoO3vdmRSaFtKFkng5x
 4M7I5KMa/62sYYkKQ5bV2Zv3syQlKxQFFZeKre8bxZrIxdsWoqqVuO27vAJdugIgcNVtICndWdF
 vwYSDfeMBI31IhVOQvvRyr8I7hT/cvIZyqPL2izlXe0V9FMvgPOPqK+7VmWPGqx6DYJ7OwVUDmS
 auXuiN6lK9wJGktLoqIGNn+q55VJwe2wY9+iVV2y2TFy1oTmQBgj2jcPAs10eg4IkLacxWPwYr0
 k52+YMt01RA48QDo5UoSsR60y06cf7AbJVDunS6/p61RJgYtfNreJQdKecLBsMHzgOaFxjx9S5w
 vmjtI/Eq4ylFG39uBNbwB7zZiefIx4hm5kN3Q9c=
X-Received: by 2002:a5d:5f06:0:b0:492:e1a6:90f9 with SMTP id
 ffacd0b85a97d-4d1e8dbcf5fmr8751962f8f.18.1796465716973; 
 Sat, 05 Dec 2026 02:15:16 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:16 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:39 +0000
Subject: [PATCH 04/11] mtd: rawnand: hynix: Add H27UCG8T2ETR-BC init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-4-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=2834;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=nS6OV92gLPs4N/9SSkmMUDaN5WE9DT3dhz6of6SQCeM=;
 b=O62j2qtCZ01VBGNPys6zsH8DtapCn1YeYwJennVVA87scdrmd+DxD1As6Wh+xsgu6Z2ob59s+
 1Ymj8TJCnURCMrJTWPfofJx90h3AAlLjg2CbrUZ51FcOiokDFBlajfN
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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

The Hynix H27UCG8T2ETR-BC is the 8 GiB MLC NAND of the NextThing Co.
CHIP. Like Linux, set NAND_NEED_SCRAMBLING for it (MLC cells need
randomized data) and attach the "distance 3" pairing scheme from its
datasheet.

Linux matches the chip by the "H27UCG8T2ETR-BC" model name from its
ID table. U-Boot's full-ID table names the same ID
"H27QCG8T2E5R-BCF", so match the ID bytes (ad de 14 a7 42 4a)
instead.

The same table gives ONFI timing mode 1 for this ID. The datasheet
(rev 1.0, table 2-7) allows more: mode 4 is the fastest ONFI mode
within it, since mode 5's 15 ns CE# setup time (tCS) is shorter than
the 20 ns the chip needs. Use mode 4. On the sunxi controller this
relies on the EDO fix from my sunxi NAND fixes
series.

Based on Linux commit eec417fd317a ("mtd: rawnand: hynix: Add support
for H27UCG8T2ETR-BC MLC NAND") by Chris Morgan.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a CHIP with this NAND, together with the SLC partitions
later in the series. With mode 4 the sunxi controller runs the NAND at
50 MHz (a 40 ns cycle) instead of about 27 MHz (73 ns) in mode 1, the
same as Linux 7.3 with the chip's datasheet timings; U-Boot attaches
UBI, mounts UBIFS and loads the kernel from it as before.
---
 drivers/mtd/nand/raw/nand_hynix.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_hynix.c b/drivers/mtd/nand/raw/nand_hynix.c
index 547ce7c9203..7eaaa0f252e 100644
--- a/drivers/mtd/nand/raw/nand_hynix.c
+++ b/drivers/mtd/nand/raw/nand_hynix.c
@@ -69,6 +69,27 @@ static void hynix_nand_decode_id(struct nand_chip *chip)
 	}
 }
 
+/*
+ * H27UCG8T2ETR-BC. Linux matches it by the "H27UCG8T2ETR-BC" model name, but
+ * the full-id table names this ID "H27QCG8T2E5R-BCF", so match the ID itself.
+ */
+static const u8 h27ucg8t2etrbc_id[] = { 0xad, 0xde, 0x14, 0xa7, 0x42, 0x4a };
+
+static void h27ucg8t2etrbc_init(struct nand_chip *chip)
+{
+	struct mtd_info *mtd = nand_to_mtd(chip);
+
+	chip->options |= NAND_NEED_SCRAMBLING;
+	mtd_set_pairing_scheme(mtd, &dist3_pairing_scheme);
+
+	/*
+	 * The ID table gives mode 1 for this ID. Mode 4 is the fastest ONFI
+	 * mode within the chip's datasheet (rev 1.0, table 2-7): mode 5 has a
+	 * 15 ns CE# setup time (tCS), the chip needs 20 ns.
+	 */
+	chip->onfi_timing_mode_default = 4;
+}
+
 static int hynix_nand_init(struct nand_chip *chip)
 {
 	if (!nand_is_slc(chip))
@@ -76,6 +97,11 @@ static int hynix_nand_init(struct nand_chip *chip)
 	else
 		chip->bbt_options |= NAND_BBT_SCAN2NDPAGE;
 
+	if (chip->id.len >= sizeof(h27ucg8t2etrbc_id) &&
+	    !memcmp(chip->id.data, h27ucg8t2etrbc_id,
+		    sizeof(h27ucg8t2etrbc_id)))
+		h27ucg8t2etrbc_init(chip);
+
 	return 0;
 }
 

-- 
2.56.1

