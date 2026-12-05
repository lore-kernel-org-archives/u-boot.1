Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F0A606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ky4o+sOc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umJ3mnew
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3053C606D0;
	Sat,  5 Dec 2026 15:58:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0_6siAGbUUlY; Sat,  5 Dec 2026 15:58:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B04C60689
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486321;
	b=nDUf/Kk1PRvO0jsDyrtBDzqRfF+q+uiKnM339KGYrpCCKxyuWvZQtBRI18y1wSrt1TeR
	 CtEcpuvaDDEl/kaiM8mCuJ3moxCLlGlcRhRbpDjlKUnLOkDs1kXNdSJuQZRArNbe2f5x4
	 RzUxBLMv1VlGSC60XYXptnYZCHlYMTkca9VGkIu5Xug9rNTqHXJI1EgfZY4qpOyHujBhy
	 Y3tcU83wtYQnFk6hF8OIqDGJPJ6rTWf8XTTjpKVtV7p21fWdso/NkOQ4UqxssN/6EPrnB
	 FmsyTQXKYx80lDAcZxTO+lMkb/ReVh91/hh1h1ciwCBOuIUPWLyKluAYOcLzkyG7ncQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Lw5STjaPtSQ/Cwnxbd8zPiyT13K4TZKmC10H0KUfrjU=;
	b=Gitlk9PLTR0kiz29Sz+lPwfYxjqfrv/b1b9wZGB/BAGYfgnl0Tkti+rv3jDWVTECVU03
	 VAJNqVxVzqIKn2QxreUWsXJi2U800Nwt7x23kmdDPYwP5kxTWfODabH0OaE7spOiTUt0N
	 V0Bguseue6OzJJdNm/dGWJ0qRYjVJug8oIpS8gT6VZ3xUPKiAuYr5Kf52bJbGswTTtw3h
	 J73QrPlgs16fixUCNnYkVWLZSNS2ddmBtU0HizWGcKtOPvwJmgPXtsB9lWlanQnJQ6RP9
	 YthT4Nijua4uv72ulIhRQ3lXGK2P27ol/gFlWrABgH6jJxh95hxe9v/WwNVdnkz6sSg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umJ3mnew;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486321;
	bh=Lw5STjaPtSQ/Cwnxbd8zPiyT13K4TZKmC10H0KUfrjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ky4o+sOc8zYQ87EfGH6PG/bzpHY1Q9lnnXZEHKGe4DN9TZRqA8oAP1pOZ37IXTlTJ
	 NPXCLBhZ7nqMeJcEsH3RMAvXr0lyLSqJ4X/WaSlBxSm2pJyLSJq+ZxRQjgoNl+/v+6
	 58OGrvU9PP9TuehJ1Nul86iSW4e2N2UmNbBnLBfnr+lBtTcQRUShF5JCIBfK8hCJ3l
	 oaxajozJKR9N/1WSJ+g/V5JQ24utigN2TVv+rHi1IAOxTGh3psOSwbnxtMIZxrAnH4
	 gV59qAvdzy6rRPoKIBvBLuarAUJgojsRRH/AXB65lSixFpz/kVEQuvAGy+bKePBrob
	 50L/za4AH0HNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B04C60689;
	Sat,  5 Dec 2026 15:58:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4663936A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3869460642
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9unXfHM6PM6E for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3870060635
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=umJ3mnew
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3870060635
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:24 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1180880f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465723; x=1797070523;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lw5STjaPtSQ/Cwnxbd8zPiyT13K4TZKmC10H0KUfrjU=;
 b=umJ3mnewnLdTw+iOZXEaFGDuPkTiPZ4/TAZTxtBAt0vR0OzusXjjFrMfPH9a7NtpDp
 esB3SL0RzdTHvQz6iRxN1qrFG0vMNcAsnsZacCwPlTZ8KiKW9KIKM2MRAYEXtFwQWxUJ
 qxMN0oyr9vpoFnlcwtXNyy0vw8JXvzjhrCC7eR4KNVzW0JMxW4nvUBLe6jdUELbKU5CI
 BM0j02FamAjicfg4HL6hvIQqTcC8npsMCQ2OtnIZ2ltT2SbE8Qloe38MNGL2a3GeiXes
 n524NmJZMCYgkM/UJzD+bBqvpxwGxbLGBEXaKGOB2NMCCSRgvD83pcwuj0fsBg0jsu4b
 8gPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465723; x=1797070523;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Lw5STjaPtSQ/Cwnxbd8zPiyT13K4TZKmC10H0KUfrjU=;
 b=ddrT/gXZf0/LJl1+CTtOMNWFHRl+q5T9/UyhBapNA2VU0buHhihlROv19EAqvXj+hW
 THq8hswEabrsjWOu8bg6k2hm0k014XsNnCYZmu3w38+1YSXgK61yveawM8utjzbtVGZZ
 OCnZGEtwuB6a7c63kttBJYsd9ij6X465kPlF/wYxTN1xxe1Zgw1YXtLx4+tKks9dKS5S
 LmLMGlzhKPF57UYm7b1o00Onzeso6Cf+ZDnIvR5EW2AdrCvusLlGnZW+VdXKfG9DBtmN
 oqQ80RUltMhP5vfjeCgnTdtGqroHTeINSmvTdPtu9XeOCJaLHWd++4MMQJ4Mkh+bWRRu
 SUFg==
X-Gm-Message-State: AB4q+uGN8spHCbjHjnQ/K9kNgMbTrn6oGpbfGxHO6QWxwLP5c1e2w8nW
 jthFnAM6B2gFNLhVqtSfOtZhbsHRjcidAIq2zOl18QFTD9nCpW/BGjuk
X-Gm-Gg: AZFdTZfEW5XFnVPiSCbsX1BMc7bFbvvnYdxq/8M1ZVFHUqc3VyhfCEnDpp17wYyxJOU
 eUA58R6CKoAXsI+oS2T5fuvg2YDmJry3Y1RdhFPpLeDLirETsh01XclQ8XqEuCI+g7XWxSgFUxw
 V9PTReqhASJIm2aBs3Kt54V9MPqjEdgQHbHQJLpWeRuVfXHdgtN1AnrpKRWQNYNjxLNa751BC9S
 LYKUg3daihgjYUcW56yEmKDC797mM7LSRePoXZjO8wWQRsxRyQwLT6NlW/E4wMuHLoeW1UBfVV5
 4J46iVrNBxTdIuyTmvw1YYIqecAywAeuv9fWe1ewKv/sQSPIL/K8VNluzih03L7YVJnwW6MwkfH
 Lf1D5vop4sTwkGI+AWVrUABVO8w72xsVdHKQMQZi9zLF95jhQMQN53Won6iSKxn/DmjR38KP9Qq
 T4fjjiskDN2aTQTaRIgEGW0NDKeQzK6tmkkJSbwm3ntA0FwXnfmuLhS04ojG6wrsqy3g/1vtBXv
 GhFZqsOmPMguRSuo7DeDa8QF7NJTsEMtjtNZOZoMxb8PpTIc4nlOAo655+xM3sKkl6FcRUgxOuW
 0wCpqH/sA6nFCvK/1Dyyf9e+9d/zHFBwLMxdAA==
X-Received: by 2002:a5d:6602:0:b0:4a9:9a59:c7a6 with SMTP id
 ffacd0b85a97d-4d1eac5a93emr7553469f8f.16.1796465722692; 
 Sat, 05 Dec 2026 02:15:22 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:22 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:40 +0000
Subject: [PATCH 05/11] mtd: rawnand: toshiba: Add TC58TEG5DCLTA00 init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-5-6d7d588365af@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=1646;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=iBl2ar/mPdOuGz1/VDoVljjf0ze44Tf7uIFbjXYsaQg=;
 b=O53R/BiO54XhP1c1xLpvAe3HsB3Y+KZz0LiFBEvm6rSMykrHSytMksmA54Lvi9Uc+pWgP9pUT
 VBw61PA8x+LD0/0HFOBw0hj030mBXXvpn/I/JS/GrBONXzwxC8RLOr1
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

The Toshiba TC58TEG5DCLTA00 is the 4 GiB MLC NAND found in some
NextThing Co. CHIPs. Like Linux, set NAND_NEED_SCRAMBLING for it and
attach the "distance 3" pairing scheme.

The chip has no entry in the ID tables and is only identified through
its ONFI parameter page, so this needs CONFIG_SYS_NAND_ONFI_DETECTION.

Based on Linux commit 5338ef99c951 ("mtd: rawnand: toshiba: Add a
specific init for TC58TEG5DCLTA00") by Boris Brezillon.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

compile-tested only: my CHIP has the Hynix NAND. It is a straight port
of the Linux init; a test on a 4 GiB CHIP would be welcome.
---
 drivers/mtd/nand/raw/nand_toshiba.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 99dc44df671..7efc14eec51 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -65,11 +65,24 @@ static void toshiba_nand_decode_id(struct nand_chip *chip)
 	}
 }
 
+static void tc58teg5dclta00_init(struct nand_chip *chip)
+{
+	struct mtd_info *mtd = nand_to_mtd(chip);
+
+	chip->options |= NAND_NEED_SCRAMBLING;
+	mtd_set_pairing_scheme(mtd, &dist3_pairing_scheme);
+}
+
 static int toshiba_nand_init(struct nand_chip *chip)
 {
 	if (nand_is_slc(chip))
 		chip->bbt_options |= NAND_BBT_SCAN2NDPAGE;
 
+	/* TC58TEG5DCLTA00 is only identified through its ONFI parameter page */
+	if (chip->onfi_version &&
+	    !strcmp("TC58TEG5DCLTA00", chip->onfi_params.model))
+		tc58teg5dclta00_init(chip);
+
 	return 0;
 }
 

-- 
2.56.1

