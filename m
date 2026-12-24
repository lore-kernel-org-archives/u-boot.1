Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDD5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F2vPVeYH;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=hjjFfSsR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7AE4460B4F;
	Thu, 24 Dec 2026 12:10:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2KHMInAbTbCV; Thu, 24 Dec 2026 12:10:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5F3AD60B51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114233;
	b=YEHgT0PS1Nvgq8DS8ryBssgCbdI/xfFkkNtkFoVJc3jkFq8SJFNgVbAcGzUwz+uOjsr2
	 b26pSnsj19RnwQWd9RzngsOqiA96yY41lpZA2Si50CKW1rayyPwl9+ox25rvOj6xDchR4
	 3E4fl85xqJARc3mCyTsLMG7f6zPwHDQEqLmTM7Q5N0JEUtvs5U32nXAxFKYVOgErsQi9h
	 ullAXAutKlJChtEoDcQ9nfh4cdd+yWlOFvakE7e1jwZ0FRvFjayQo24+h7paSPdgxs9/3
	 /QtEyN+/oW8t1GGjqwq3NGybcffcNx8oMc/COKf7T8vNOyzbTiGi6WZqTWCYI5aH+UA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7VP9pjlVXGDvT0hdrqlkWQeYKgB2whhtny8iNmIA6U0=;
	b=FT1IpXuZ9JlpX0SEUQwvYpfIKzYKYqVH91FViKrNaLY3sAWUIHMIhyVEIKo54HzKAagf
	 +pKfgf09RX3iMBpkIXYrHOBdWrQqYO5gscG8BA3JwH7KOXd+Js+uXfv4EL08ejfPb6fc4
	 B3Amv4vihuKgWVvhJuYWEr9vmxEfaIGZ+o3H0+JEHZmLm/6rSj/0HGURzPmEGXIfabvtj
	 z+sUYQe6iHicTPmjYNin26Jhf86IaiMNTB82b8DN/0nvh/1Cy7lYe3oKVw8wfvhk/i3yx
	 ebWN+njjD5vV2QCKHhX/LQGLLCHbE1gaVlLRCDAGclawT38z1KObGJVRZg7n9ql0XQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114233;
	bh=7VP9pjlVXGDvT0hdrqlkWQeYKgB2whhtny8iNmIA6U0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F2vPVeYH7Cb6eAJO9AwcOUwk9IYdLOG+pcG/CYGE/dKwVRSzps45yFfQMXscfE0an
	 aGVGm9s05Ag3bHRtGCB587KJWIJ+hlcy7k+Qn43JWlAIivILh+utFW0Ddbvv80Fw1e
	 bgcZ+1cpbKYV4PZq/UFwP/fI2biFjwe79ErwuW8CxSNdCPDactTgDWa1BVgmahnDmo
	 R2zTAAlwNmvANJGL7Hqie/c6CaV47tXty7QyQaPgz6aJZA6Zj6F5mPpjgvebTE1mwQ
	 uL/u2ql2R+VYW8sq/scPeItusVSUuCyxNqGGz7FWHeSqQyJLEFxPaxqa6onZpoxo+4
	 yxXvwMAnO3mOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F3AD60B51;
	Thu, 24 Dec 2026 12:10:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4218C75
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F61B40D61
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w4WiSk39o9Sd for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A69F040D52
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=hjjFfSsR
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A69F040D52
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:20 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso20642995e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114218; x=1798719018;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7VP9pjlVXGDvT0hdrqlkWQeYKgB2whhtny8iNmIA6U0=;
 b=hjjFfSsR7YhQuLQd+tro5xVS2JfNBS0UzdnqRm7JeKiKogv4rYWyNA4lC4/V/zl4M0
 AZIF4cYlNmX6ov5VJXryocGNOkT5JBK42RVO2hjDtmWs+LAZzF/u+PHQibeQaTsn7YHO
 Ok6zDmuRIKnUp6/IPPZo63d3wIM0YRIzqZd89Lz1h694jOVGTQViviYWZy4PynpqSooJ
 DZ5boW3M0l5LHmB8fg1MrIgE0vjas/0W3pG6w8BxD3vUgVC2eQ3xePPWTiL6abAVRYPv
 VO25gAakyzG7kON4nU5MlN39WrD7ZgWDt7ISdsvthZoPwnAqN2Mpkn/ob9hugqMdLXC2
 U62w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114218; x=1798719018;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7VP9pjlVXGDvT0hdrqlkWQeYKgB2whhtny8iNmIA6U0=;
 b=UhGR/jpzqQA17hyVPJ5du7CGExRCJuw9jrvxBlXnMsnoZFX9mNTDVsxPIQv/b0G+uw
 BMKJm1nxk35mnTDe5tSq3hRuEy1DX/q/jfsB7Brzawz1wwBmKp75FAziz8HZmmcm3ptU
 C/Tb6w71W4JEStt1LwF5cI2ugb1ahI2FXMLXRnR5CvE0TKnx96lc4cRQn/cQnRIIzgO6
 HfjSirQshGGdQobCjwbV/GTNIqvE08irToxZKdQH3/PhX3fNouESeCBkkxsq2jq7lJVT
 FhKJouNDgJEgc+2Sh9IUkurRcFWzZhj3nRioTC9sri5HX3EevNG3/hW1sWDgxCbe+AmF
 3K2g==
X-Forwarded-Encrypted: i=1;
 AL+hErFlkjEuZIJM9uz9rrM9WMFd/REZvULtc3WSQGsuErzmn/dAAAqjwRhAYKEo+O4MiivmxtiC5QU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFUccelWSC81Z/XZKNDvJTvAK27RK5S87vA14gpTv+4hZ7dNoQm
 BmOBiTIeK7li4suCqV4Dv7rhQMnxg9FdmTxGA7gR8iwy+xp7Mkdf309ajJjegp97wFcP/b85xX6
 3H4saQ20=
X-Gm-Gg: AZFdTZcnK25aMhLgY56osKsvP1Hq3AGPa8usLs/RiI/Q4ytC85XLn60HxVZgOXvZl8Z
 Ak5IXnjFMu6bU2MD7MOo7Rwbacb/H7YAqFxXnGgfnHvd2sIqSPnctYi+IHQDVFecaVLLtwD9ugM
 NUHKFyhvq56o9goh5fdS2G7gDxz2EMHNLwtbKREhIzdTl4b1r0wCja/907YeP6KLSt6SUTnBgfG
 5FI+Lvd7LVPnzwt8dJYt9XwPUEkmdXZxIOSuRXlh49+Q/dpBxLe6KTGZ/a9F6ejYRFs8wpCCXyY
 gBFqOfbAk7DR4BzodwbJgl9FQ1Q9CNiRHp1u1uwsLhzyrWyVDJsn1T5HcOtKaDAtpkW+5uBPkWQ
 XZleWoiGp8BCJXhJmDY0jJq6bZ/lqqpRIAttwbK4X5QGgm/oGhFd9vGzEJ0LONWVBKmud4B93Dx
 9mmJ/WAx9Yr72x3jm1s0t6QLTiN/8BqoVkuIGrFptpCcoIDO4V5oCZJrKWY600h4ptDKQvf663O
 r9Wgi4IBZG5m+ofVGcT2HOT5KZEJM6YWg/Lp7e3JwGrggK21YxC56JTQTuQ18j+hJuvnCfonLbl
 jsgKAGBG9SLdhB6rccN+2C/UusENSGMwhsDAF/tV+1fKZUYX7yv+pO9wXEfxDfxGNUITof71Z/3
 hy37T8/YpcHVC+lOCEIKw1Ez4qAYerTxRTIR5KZh9QBxXmOMe5xJUS4w0uOHhGXcSj16h9v7yeV
 hRVWsg++zmuMr73m9uRaze8CXiWnUDqIyhfDtE+z8yWfwYt0kv99yiInRJItrL
X-Received: by 2002:a05:600c:4f56:b0:4bc:309d:86a8 with SMTP id
 5b1f17b1804b1-4bdcf8b762amr155049035e9.9.1798114218673; 
 Thu, 24 Dec 2026 04:10:18 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:18 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 08/13] i2c: i2c-at91: allow selecting from ARCH_MICROCHIPSW
Date: Thu, 24 Dec 2026 13:08:31 +0100
Message-ID: <20261224121002.254921-9-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AT91 I2C driver is reused by a lot of Microchip platforms, in this case we
need it for LAN969x so allow selecting it when ARCH_MICROCHIPSW is used.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Patch unchanged.

Changes in v2:
- Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.

 drivers/i2c/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/Kconfig b/drivers/i2c/Kconfig
index 0b5225fd3f5..ce5d3be5a7d 100644
--- a/drivers/i2c/Kconfig
+++ b/drivers/i2c/Kconfig
@@ -163,7 +163,8 @@ config SYS_I2C_ADI
 
 config SYS_I2C_AT91
 	bool "Atmel I2C driver"
-	depends on DM_I2C && ARCH_AT91
+	depends on DM_I2C
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	help
 	  Add support for the Atmel I2C driver. A serious problem is that there
 	  is no documented way to issue repeated START conditions for more than
-- 
2.56.1

