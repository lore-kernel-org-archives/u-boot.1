Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D61606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fBwCoi6T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irS5PX0o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A85C80BCC;
	Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Cfynj_AGJhK; Sun, 27 Dec 2026 00:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 18D6A80AEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330673;
	b=Oe/Dw6vZV0+RliN+usKcWBWfP2p9uQA4yCa1UtlFCJ+dJBFutN/Th09sBLvfpnqKBbuo
	 +ARihfYI+CDi6s5lEymjRm5GYf14zNPbX773iJirwaW9Rr7bNxQ7gF/pzeJJExKnNeufq
	 h82n4Y4pj0mAid7Kz6Mq/sTAy9ELrqs3uD1psDpZmcFu/1rhjk2q9f0INsOVxV9gXUAaP
	 U0oJyAQ6+gmy9Yz1GMEmg4JMmG1J1DNCk0+V7idX77jakXJTW4/cY3WjxZYzAGA0g+PTt
	 BTLOpi8JTLgyP2kQAZB5BbAT7R1rN2Vze2+xK5pgvCjgT+Qih0j/jjMDr4EV2VlJ/gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/eQ1//1Ma5BGB41PeDavcFID51ahlK1vG1UwJ0K6ISM=;
	b=PjigX4t+lbLCgsad7/iLAEtJMWz2b/+9ygYASSwLpo1wuUIRIe7+DptHn4AfUfD5ZAWC
	 /PkFQZFObnU9Aokh8aVk0yyTheWc/kfETVDL1Ce3KU2SKX5WLXGxPoUT3nF/fWo/ZNhGT
	 5SsnXdd5IDiJiXy5ML1p+S18jjNHhDjLeU3/fs3zng9owYJcYsp32TnE7ycFOCEvDEgNu
	 zEE5dwMmR/1N9uouRuJGRj54hl770hyiTZpIWdDagmjn/PvoIIT5iD7D3+6G2gdHf7tJ1
	 fnd4zHobodhkT4GtlETrso9aJ0S7o+EpN4tcKcooBhN8oA2e1O5vo/Og6+DOUTPx7tQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330673;
	bh=/eQ1//1Ma5BGB41PeDavcFID51ahlK1vG1UwJ0K6ISM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fBwCoi6TdjNtvFpjKioZVfFOYn7KvEziNrsXgMC53/fMyR2rwrNkrGbvS0h+Cceor
	 K7eut98ihSNici3WljPfiw8b7pfi9BKZ3PS9Kg0Ek9Cr+z5oyZfYNO33+qykzOQQMO
	 U22AggRosykrF6C4sn3j5wNluFbdrWuf4RIDYWdHC2JMl6Jq8rC0ZNbB4ISRTu9fR0
	 un8/CrQaRtBsLXd7fLM+7AqLaYMJ8chFDmpEmU9Dn+8ZOV+eZeKugvNY+SvZlKrsGq
	 5VB3hBYYEeD2QS6vSUxzxwS77AjSDnLDtkqnWSzWCS93rE529oyUpRCLzgE/EiN+v+
	 MrHmNECGSYmRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18D6A80AEA;
	Sun, 27 Dec 2026 00:17:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 027AB266
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DCEA66062D
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QQpxntluKvij for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2C131605DF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=irS5PX0o
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C131605DF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:47 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-73d0b393271so2317383eaf.1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330667; x=1798935467;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/eQ1//1Ma5BGB41PeDavcFID51ahlK1vG1UwJ0K6ISM=;
 b=irS5PX0oDZKXczGj7VztqWVcWVMF3Ot3zpKxhLeoakkSH7h6I3AubNmM1bqUVRtNwf
 vnMpNv8rYd+VCfL3UWNskUlY2tin4c66go+nJowl68Xx1gQI36sNOLqi5bwr/coH6JUU
 ZS8as7vtd510ZKSGNP+fSfSiTC94AqX+ZalzChavMFEOB5eppbr8KSeFqzHP5mHn8SfQ
 6pHrmoeMqwns3i6XsCRUZ6FdU2VWjGPkl0g3vXIu/oNYAR8F+C/pyHD/vJdSEwKxY6kn
 6sawLHVyO7qAjaj0EsgB6e3hwWZ/DFQSfI9nd4NfRxJ1ZDU8qWk6UkK8pQVHcS3Acez2
 K+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330667; x=1798935467;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/eQ1//1Ma5BGB41PeDavcFID51ahlK1vG1UwJ0K6ISM=;
 b=h0MXeCwW4Cg45zOSzUS0dqwFG0iPq2BuutVf6u69Oi2aYBpVaIHawX65x2Qa4i8/kv
 QcfUOrdPORPJJPPBo/S34jTeaSBh5Bh2xbNe8w58AlAR/yC57j7rTj6HR8//0y+/DLED
 UDtahvv0yp8uxvFdPsgA1yZR+D4iroHAA6WFzOr4FOC1Zmr7y/cLjGuzFpH9fcZq3yAh
 +J44maDrktu3tjFmRwtv1QrcoYACwKOR9c8ctlL2jINuMQ/Sg2daRsfV+g9Ylu6tXVdQ
 9xqP2gnQITwr5bHI+VGi966ZYqSqBbFvyPqRrlw6Vj04O79177lyt6SKgNuHP5t1NKGT
 lwDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF27ChAWlpB7qLDLxyM2VQHIwrRXkfS6JctFtESpdDr9dF8WOJTb1hK2wKaGkeYIJT/xQm5938=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHjlKdmjUeP80RNbqkr9VsjOlwTyofTj2lWY15FjZ/CTS/YMBfz
 rulPfO6s4cvACO7EiIdjf6vCqluF3y7K7MEFLdIlb+ZkGqhkN4KVvDt/LkxhqQ==
X-Gm-Gg: AZFdTZfS2116BLgxD71eLpWWi+SA6+823ilz1o7VtS7sqUuxdlCZrdeyTEtbCnskzjs
 2HvFnFFyDwDpBhKEabarOvKnRSjirokYdPo1AtXZqhVSekdE3+doCvlS3Zzoxw5i5lU1eap+Djn
 80de2jalnp7q0VMgPjksBpm501XqxYpl5sh59uqdCTIqF3+9X6jYTcfs38GCrb8guYPN+8SYCl9
 t+0GEA5DF5b79pkspAalmjk0nTiPqtR3yOExJloXWXamNs8ryrASbagvGEuTlWlIx/uer6xrirT
 m2P7InmBVSVz5buuVG8OzuefHcgmsEnGBM96aCjbWcMwoL2cL5euPSh+ffrO5OuQXzjWo/c8JIn
 00PgfUUy0VEr6Fy0saIiBRV6LG3hFZQn+cEypjs46wmrLAv2b/PolgHn4mumVukfyI3mfzZk2jL
 7Ds+PL06WpHlIqwzrdqJuvNkggkpq808d+Uhe7XHMrLqYDLcTgY0ZU5A4AjVaN3YzG+ebUvO6DL
 q6R+y1dfIUbEq0Xja00cb3qU0uRlruijBkog0yHwBuZdIkTDZbaj/BnRpDEovv85UCDNq7WffAN
 7azuMEZkHu3bepKl3VFmxUkxoc35+AlCnSvVaUS8aS/t0cWsjxMkAs6ENFw1u7hBk+RvzQCOqsl
 6M1k6mFerVuW6U3Prjbo9uWrpUhx+N+z26YUC0SyUyitR6JmxtZdNEP6/bdVxKGkVS7ePtGHV0s
 KWqgMKqRu/QpKkB2KwnRMwUkVC5ZqGiU5yeHJOgZh7EaKlwenv7eYJjT8dnI7zx2JnPRqw0FFgW
 dw=
X-Received: by 2002:a05:6820:a298:20b0:71a:f0dc:ed4 with SMTP id
 006d021491bc7-73ac6679c32mr9024577eaf.55.1798330667079; 
 Sat, 26 Dec 2026 16:17:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:20 -0700
Subject: [PATCH v10 01/17] cmd: aes: fix DM operation handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-1-923fb363742a@gmail.com>
References: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
In-Reply-To: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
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

The DM AES command path takes operation-specific arguments after the
common arguments. argv[1] holds the mode, "ecb" or "cbc", while argv[2]
holds the requested operation, "enc" or "dec".

The DM path checked argv[1] for the operation, so the ecb and cbc
commands always returned CMD_RET_USAGE before running. Parse argv[2]
instead.

Fixes: b01444aa14cf ("cmd: aes: Add support for DM AES drivers")
Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 cmd/aes.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/cmd/aes.c b/cmd/aes.c
index 3fd83013ffe..edcd87cf11b 100644
--- a/cmd/aes.c
+++ b/cmd/aes.c
@@ -175,9 +175,9 @@ int cmd_aes_ecb(int argc, char *const argv[], u32 key_len)
 	if (ret)
 		return ret;
 
-	if (!strncmp(argv[1], "enc", 3))
+	if (!strncmp(argv[2], "enc", 3))
 		enc = 1;
-	else if (!strncmp(argv[1], "dec", 3))
+	else if (!strncmp(argv[2], "dec", 3))
 		enc = 0;
 	else
 		return CMD_RET_USAGE;
@@ -223,9 +223,9 @@ int cmd_aes_cbc(int argc, char *const argv[], u32 key_len)
 	if (ret)
 		return ret;
 
-	if (!strncmp(argv[1], "enc", 3))
+	if (!strncmp(argv[2], "enc", 3))
 		enc = 1;
-	else if (!strncmp(argv[1], "dec", 3))
+	else if (!strncmp(argv[2], "dec", 3))
 		enc = 0;
 	else
 		return CMD_RET_USAGE;

-- 
2.53.0

