Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EB7606A33D
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 10:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=swKdROE7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhIasAQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C76D608F9;
	Sat,  5 Dec 2026 10:06:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cu9IIb058IqH; Sat,  5 Dec 2026 10:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4651660904
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465199;
	b=cz38sKholLtnlhO5v60WZxzyQkAwtY60HlyM/9YnDUpKVFRmLGvLkE1jw5WSR37hVWJk
	 javMdQ6VNJ2FtmJqNrUavS/g3qZYDIMCh1EwhlOkt9dcD93nahG0jcRoOVwMFAi0i6bqy
	 cSsjV1x8TPY0kRunUnXlrJz2wDL5EytFDNpnB6fdldRfv2Te4/T2JZZZmZZ0BWQ4IO+nw
	 SjXpzUTotZop97CCi39iNVvWkXJ1eLcCMx5OC11TF2DaTprQ8fiIHShujCCctuki7TeVk
	 LXpM0UmDZCFkKiORnLNvd0SBJUWgv3ZQeLL+ppiJZzmUrGWmU63p+OCLStX0n5Jtywg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465199;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AIOVVCAw09T3SyTMPTYcttqbQjXtyfUzo31OUKTIKoI=;
	b=X8iy7zawLka6CVLKpZmRKqs8jbe2cCeEWLq2TAiCmiAYtIcmueYUyxLWjLMYpvOMz7AD
	 ReKqzcQjleB0zMVR7G6ZqCcTuqIAgpmkdhXOt69UzIjdEC4OBpGZbryNEoUkp1k3R5G1A
	 irOn9sXtcj2Z76KEqDupVIlr51VKd0NmIUsv2W42e0jf7qybV9nXLyIPbPvs8uvH7DSNx
	 FzTmT4amAaZDbsDbuJp6UyM5dAC3kQ4b+UJPpGVPO6hV+bHBNFXVdWMXK+Y+iOSh+Vzct
	 39MZeRxQkug7x3Y17dhWqHGEQYn515MccRmHlzM71Xo9Cu128hLoc0X2ECTWzRwjy4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhIasAQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796465199;
	bh=AIOVVCAw09T3SyTMPTYcttqbQjXtyfUzo31OUKTIKoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=swKdROE7DrL8veLntyGIeqz6VVs+gRAjx3TwwgHiZK/gC+KU4e79IAT5wCnVR34zH
	 OcbgFrREkbZIO/kjuGbSKj/Jh9Px7/6UTSZOpaUPCzVXouqInLvOrEq0X1QBzk1Egf
	 whWbZ+H3NpP/P6J22XvtTL99Lm4osoSy7EcUfhIfyDwniG9Ucci8/wYiYLtAIcKg9O
	 EvvWTGf5eKrYOEw0UV1Tapmg8WbQEFgUgziRvAklIMxFFrgE4TPmytRIEMv7ABEJzh
	 EFFRINh4jGw9xkEAZnqtW7mYVC6+ivKh6i3do2gRsxtX2rA2eivXKHxo79gAFVwaX1
	 YLMYxq0WbJ6Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4651660904;
	Sat,  5 Dec 2026 10:06:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F9E29BA
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4DB356066C
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5nQn05t1LxGY for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9CC1560689
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=umhIasAQ
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9CC1560689
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:27 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id CFEE084717; Sat,  5 Dec 2026 11:06:25 +0100 (CET)
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 1A960847F0
 for <u-boot@lists.denx.de>; Sat,  5 Dec 2026 11:06:18 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c55429585ecso5536766b.3
 for <u-boot@lists.denx.de>; Sat, 05 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465177; x=1797069977; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AIOVVCAw09T3SyTMPTYcttqbQjXtyfUzo31OUKTIKoI=;
 b=umhIasAQ4zmwtHJPlpIiMEaL6s9gECKUNupEaKKq5vIAdKLAg51Qz+hGz7vZSckBTG
 thd8ed+tPYrRTd7F19dpf3TJmOyMSetn6rukNf6sMgvfISWboHMezMqanpbsrFGchLVB
 McfRYRKgv0wivvrfOZA9yN6Ymj2P4WFS59vuddiRDHlSb88uM2utomi51tAceqQ1PS02
 mttYxXBXltyRN1V+sl+jxBqEA+tmariOgCdDBSwmjTf7qwd1CbxoM2qyImQICX20Y/cb
 1bA1agBx1OZjap2xdK3S3iJB4/u8aoi+G8H6Z4r2PSwHfb1lNqpZgpyh4hBz1/IPnypa
 yO8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465177; x=1797069977;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AIOVVCAw09T3SyTMPTYcttqbQjXtyfUzo31OUKTIKoI=;
 b=ZODD2bq9+SxTESCHkf8CFf+lYNQ6pnEMfvczBz307/t6M/MO5kxuvY99U/2lb8orJr
 z+dAE8znSQ0X6j7jBLQ9/ScDBTxfppPp6sQseIbagFSXZRconDz4UKpeeZv6ySklCNNN
 wAoVA5o6Yvde86hKut8alPUaEkQa0fn8hYkA3MgKZLQhUHpfyqB4wOOv4f4amj75KNXl
 pBQk+gp0ybCLe4CvfsSulolk6hZ57jtC8c8wIVGyJ3Zs2DivyEXh1LT9r2Er/NASwrIB
 KioR2c9k0m16GUUqXhdlyHAKPoJudSFeZQmqQUz4RBeMxLPgyGqv0spRGrzJtgZOgQK7
 ZkIA==
X-Gm-Message-State: APuU4Z/x+mVkcqf7KZT/3VFEF9g8RoZisa8Xx4o9WAHORu+jx0Imecyy
 b00bFlmo3B0G+L/MkFH1fmU0/mTnJqtCaYDXT03xK9WahX713qNK8aCv
X-Gm-Gg: AZFdTZcsi395hDSFkWZkWrdLIy7czYKI/Ui82A8rJMhk4qmstVyYteA9NFxaQeY16Lr
 vv2JVxm6JrhqdA1TOrxSSlEyJLXfbidx3tyRt2wmnwl4+tl+EGU58bBEX7pHOqGcDy+rynoLdud
 uRNBDN6cbqNR0uqOqZ8LWlF5IYlnTlwMO/bYu6SM77X8EK4mcpgoKKeirte49moVo6tUX7ySHJd
 vqeg6Q55w0hUlcGtWO37bBYhmWV2SE31VtMHy8g0U1/awr48pHDsfp5NlZH4SIP1vcA+XiJ5cd0
 WCDQ6vjVVot+M5rSU+eMO4ivZ8kiYkcAYs6fGUl7jUPCe0gVzvPsQCbQW8uscDsRVaFlzXZXD8F
 M50TFiMhZF8uxvd0MwhztGvv/0QuWts2RdRcgdKGjGYpSVOlmLUQ1yZaoZa11yZRecmoVoQxmhm
 T3fnav0UkRLWgSy+gQ/UqUloBzdyCWncis2L/NgdEoTXohOlbwjrc4lSoqWfqrHZoRmAy6oUHr7
 hUD94GJcKPXyrB961N4S6a1rhwarG/FC/ou9glNUcf66WGOkJ1HWLxGbmQmxJMvPrQrYEpYpIir
 tNLK3A9C3FQiD0EiFJOAdWBMOrxz/q9vXhHT00+MD28dAbo/fG2wqN9I3c+U+RgYUEU1h5+CqGz
 b4HBpVsQmgQ==
X-Received: by 2002:a17:907:3e1a:b0:c51:40e:847a with SMTP id
 a640c23a62f3a-c5261831cb8mr293371866b.0.1796465177489; 
 Sat, 05 Dec 2026 02:06:17 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64dd0dsm231759366b.83.2026.12.05.02.06.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:06:17 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v2 5/9] crypto: tegra_aes: Add support for Tegra124
Date: Sat,  5 Dec 2026 12:05:41 +0200
Message-ID: <20261205100545.106967-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205100545.106967-1-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ion Agorria <ion@agorria.com>

Existing Tegra AES driver is compatible with Tegra124 BSEV AES function.
Other functions differ hence compatible is SoC specific.

Signed-off-by: Ion Agorria <ion@agorria.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/crypto/tegra/tegra_aes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/tegra/tegra_aes.c b/drivers/crypto/tegra/tegra_aes.c
index 55a4cec525b..974f9d2db93 100644
--- a/drivers/crypto/tegra/tegra_aes.c
+++ b/drivers/crypto/tegra/tegra_aes.c
@@ -578,6 +578,8 @@ static const struct udevice_id tegra_aes_ids[] = {
 	{ .compatible = "nvidia,tegra20-bsev" },
 	{ .compatible = "nvidia,tegra30-bsea" },
 	{ .compatible = "nvidia,tegra30-bsev" },
+	{ .compatible = "nvidia,tegra124-bsea" },
+	{ .compatible = "nvidia,tegra124-bsev" },
 	{ }
 };
 
-- 
2.53.0

