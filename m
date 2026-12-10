Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE01606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o1HW9h3k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s82WsGSP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76A7240C0D;
	Thu, 10 Dec 2026 22:36:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ExXHHi3X3T9; Thu, 10 Dec 2026 22:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A8FB840BD9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942217;
	b=B/vP2IIh+0JkcL2+SjAtOntCbMAl1zfFZEmABmi8ogEJzHH1NWdyyfCNBYMu5MXJSo1I
	 9jES4lMPNx4a72l2rgt169YFk9yK+fE/aGul+srsK9/BLrda7hUONv9EG1Fj31PK9VuPE
	 oaE/6Rgw6XvbbC1RQOELPLLkT2ZnTaykp9VrLP5qlNsGmkfXGRV2v0Elj7uyeUrMp01CG
	 FI9tRZhYYeIPXf58BAeiZEpbzQhqjUxPyIH7X8pCfapjLiGPHNdL8oIdc2bkrumodv9cD
	 XwDkFLforxg0UmW1mc6bx8kJebUu7tYvPpuk+BKF49cjYsACOfTPjQcnjidSdgOvTmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+h8v5saCzp/qPU8/3zei3XFLlH3u2/7xMIXOMcjNQ18=;
	b=Ka51HsoBeWPzKKg1OPNtHmv8pQiHTPgaPCc4hoGoQVOVqp/V/s371xm2L2esHvxT1BIZ
	 UTEbiTiMlj5AWhvXuJ/88SQuMpVzdYTPkf8u5KiF4WL3aocMSmYzPN7ZhPb3eTGtHEe2Y
	 KZomdsZXhMmKWgK8h6e0SnEf5FcZNZPVVL2aNxV8if7L+BESccKihcYwek2Rdn3mBVjpw
	 hB7FHP3NF6VEC4blC78BMKylQgAze0MKcBEbEbtLlsJvwXvX+0g50qEW3kKMsVgxPpSR+
	 cqrgrUpRptkUCiTdQvup0dlKd1DjFZXd6TmBNNeWZ6vbcy7vKOVJVNrO+RtVArguOXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942217;
	bh=+h8v5saCzp/qPU8/3zei3XFLlH3u2/7xMIXOMcjNQ18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o1HW9h3kzKmrKmd0ndRPDYtpYNbSyU/oTn/55gJ+nLQSedrwRC6N28v8TLREpUt0Y
	 KELZA+0I4yOzIIuOyd9+Rw5sfY8HX1zBadj1h4XeoNd6lQkRtbzLs+apfXHJTSBUZm
	 BK8o4ayoP7TS3+IPbz3r9CAD3RY3XJraLxq1qO2M94I1zvgj+l5RzV8FD8SZw+pBxG
	 hGTWaEK3Pu0wtQ3uRvV/uiyb6+lROOMpL8inLNmMojeJVu5DD06iNhwBOG1Ya/DDWS
	 kU+MtuCKAxpwagGS24YevYcXiHrytwr6x/arCnvHMTAb82rlKVXljzkyDhSPUT8bd3
	 94dArJq2M4HSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A8FB840BD9;
	Thu, 10 Dec 2026 22:36:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BB92C364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 985C7809C0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xre222LY_Y7S for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE7F2809B3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=s82WsGSP
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CE7F2809B3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:48 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4877837890fso92129fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942207; x=1797547007;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+h8v5saCzp/qPU8/3zei3XFLlH3u2/7xMIXOMcjNQ18=;
 b=s82WsGSPuw4DpNCPwPUYkZk62ixaIbO7kHKKh2maHvbNAxSMzwQU6qKKP48hMD3FCe
 632rL+Y1UIvibEJvoA37ilVrHzXysKWQ/fk4YPGHMzOQZfzkmkI3KCqfs/r7hmaRWrx3
 x+UKWL2mkgErUXvsEpcX1KsBCiFdznhVx1yfJeGWTFfE1ffzoFHXyJcZUsxhe+G50VGE
 rpK57VnVEhveA0GJXv6kbjvnqZgsOx8dIuIg3fHf/xsdHxyVULZpcv4JZil702fdYqkw
 2YTfHaOK3D6zDz/bFu0s2LA1kfoDHWYXN2VthWEYmwv5Sue1IhKFeF5SQ4qPtpm8pYAE
 9o/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942207; x=1797547007;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+h8v5saCzp/qPU8/3zei3XFLlH3u2/7xMIXOMcjNQ18=;
 b=mQQbPjuvkOw9ojJ8ULuT5Df63QjZaTM7NIhBRDR4YrdbMKG4UqLN2QuMnc3YcJeZnG
 UFxR8Q572wtn87W9EF3Ws1F0ThbZ49oTEc77EcVCEFIjpls/4kNOuLJ/pf0srAN3XeLX
 IcoSTRiPhSamO6AvxGvR+b9WnBdwidfGCLvDx3ezKND8qTgNaFzvrQDHHot98565IiSn
 K/HICA7Aiks3oaACYdGkm8i74z7jIxssHtps4dBaVjmfm53pt4p/Zq65n1GhPXCGT+80
 pgwJLFBYJK6hKSa5hB9Rh5MbU2lup3qHGG+ICq6gX5C/QWpvgbp/sZJ7Do2w46/6DsbA
 8BFw==
X-Gm-Message-State: AB4q+uGlOkNzIKCVwsdXJXJaXrss5BCn9ff+e37DSdlC0FOflCuU4wWM
 cmk1KzEkDy+XwjOyNqg+wXIckn0L4wpyoC86B6AcuJVABAQpgbtvqup4
X-Gm-Gg: AZFdTZfaZ1ivnfvc/S4Yhb+y9po9DLlmQkEDEe+EXgc1iVGlUxzZHsZ8/j3xVEyJYhV
 Z8flJ3mrmVZdA0Hph/BGH2ln5hjwKX85uGHnWRQVDKgDEqlfrADg7qnrWO59o6aiILvsG4jexbu
 3ljiBhrNIxuqwaohJWm8izcKEFZ5sN3GssiY7bm4Ss2rv0UbQ/C6OH5lOjo4paxC4mcwLQe70iB
 oa+izJL+QLDX14lPnjmqU8KMWNUEnjOpFLgpe+BT6OcgrqgssCrGSBhaYIOcRVQUJYDRbaCSaxG
 q7pV6XySRNdWpTklXCUibv1TtgS0pAignV6DtPLzjWzmAeqF4z6euSdxqTzSIogLdKi/QFlPDHW
 0hDAe+GNZ+Duus/+05yi3EBQMzMm+Muc65GPxJMSQsSEmI44r9zP/ti+A2fOehsRbojcFZMYuRw
 epD1cEIAUHV5xFOYslS9isezEMu1yaLdeUX+HvGsS8LaboZ6QqVseSNXTONCkxaHtc/t4koLhAi
 FmzPut+NU7Cpe3BCF7f+IHZxbxTdugl7JUC9eMlBMqVNyHmmU6phKyAZw2E39vWyBDRxzmTfuJA
 NISedS4zrxxFziqHGVY0D77FWzF8UeayQTvQ2LoOuqnz3gHjQ8NHt4DJxkiHy+gfu0fQsasWkSj
 Uq8HQzpl5TXvHFHcq54e+NFwbXNAj0hndNRhWW7BK9DSwXyM3kUI6v4TDyualKRDBpEvnM2HSNV
 KdRaYoPZ236V9sS2gUncpXHCPqa7FSXphBb9uGxp5vTOGIAE6Ma2LHmmUyXbXQXc1WIDeT4q8ln
 +Z0
X-Received: by 2002:a05:6870:a449:b0:4ba:d01:c3f5 with SMTP id
 586e51a60fabf-4fac4c2b155mr559345fac.51.1796942207505; 
 Thu, 10 Dec 2026 14:36:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:00 -0700
Subject: [PATCH v2 1/9] net: phy: check the first status read when
 resetting a PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-1-8a9d94a39df9@gmail.com>
References: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
In-Reply-To: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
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

A failed first BMCR read can have BMCR_RESET set in its negative errno.
The reset loop then retries the read, discarding the error if the next
read succeeds.

Poll in a do-while loop so every read, including the first, is checked
before inspecting the reset bit. Return the MDIO error consistently and
finish immediately once reset completes. Keep the initial PHY reset
delay and the budget of 500 one-millisecond waits.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/phy/phy.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index cb4fba93391..1c894bde7d4 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -742,23 +742,21 @@ int phy_reset(struct phy_device *phydev)
 	 * auto-clearing).  This should happen within 0.5 seconds per the
 	 * IEEE spec.
 	 */
-	reg = phy_read(phydev, devad, MII_BMCR);
-	while ((reg & BMCR_RESET) && timeout--) {
+	do {
 		reg = phy_read(phydev, devad, MII_BMCR);
 
 		if (reg < 0) {
 			debug("PHY status read failed\n");
-			return -1;
+			return reg;
 		}
-		udelay(1000);
-	}
+		if (!(reg & BMCR_RESET))
+			return 0;
 
-	if (reg & BMCR_RESET) {
-		puts("PHY reset timed out\n");
-		return -1;
-	}
+		udelay(1000);
+	} while (--timeout);
 
-	return 0;
+	puts("PHY reset timed out\n");
+	return -1;
 }
 
 int miiphy_reset(const char *devname, unsigned char addr)

-- 
2.53.0

