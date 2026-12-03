Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2FD606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cejZ9RjY;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=A6dCNFNe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B5E2616E1;
	Thu,  3 Dec 2026 10:05:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-GVKrylIZor; Thu,  3 Dec 2026 10:05:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABA7C616CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796292324;
	b=W5NKagsNPRrxm8Wy6O49A501w4w14WNqfCxPcClEspP9X+klVoiJjQA35Z7QRZesBPMG
	 K/Q3Y0STyTHvFk+a8O/8tUirJ1WcCuR4uwohjqw0N30P93XEmqNdylAXQ3hB3fDr/iXaE
	 D7dTRZRgcZ2slWKxwtpmepPU6bvdy0YlEzVDk/1i2G3KObblXgnHnC6ha72mT1gNtQ7/1
	 VEe0y/gUGAbbNweHXW9zQgX/eDFd+FO4tM2jdIauZqhchUiA6aNx+q1n3fnwEU0l4mycK
	 dd7BspCDkeyX3nB49Tsf2bN9cQnK5hv7nY0py0av3+uEMyxqjP8ypLdsJXTHxva3Vww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796292324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
	b=P+o6vcvLafqaQJIZ1+0aYOqLJa6J0C/0j8LxT6ECjDeQA5WMUoymT204r1RT8y3IfnpU
	 vpoBJSuUqvByiG6x9QSXIh4mObzY2hoekT2nBjXD+vSsXcjjhgRDP4q13WRQy+LvJ6+tI
	 KjYSXSa7FjhzIO50iDsrEuXKyPRiXttnv/53Xmngl9PkCGVsaAG+HN608hkl6t9glove6
	 v0cnWIPPSKDJFQLKFZrL2V30vk5+lLUj9khxqfpQWbfE1K8lP3g+Gl/tzJts5Q9tsvWTt
	 Nyo0FtAqCW4xU8XCp7HOjJRAN39kuAievYTw7qJjRajWPLSiDIMO9u++He/kseM26EA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796292324;
	bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cejZ9RjYvH1+X0Ybha/AMjR8vfmVyHOyt29ZQCnSylS/Etp8IKS8U4fiuyDL0CKWf
	 KEvyFdswPaf2Zp90OfBnzRZlBC7i6uoYK39NyjAN5cseW6igC9LUSO2oXubT4ney97
	 73eryRLxpRBuM4BYAJO8bZSX2Td/2UhNhPqQ+TgVfoQ/xDL9ZzYAsRmaurBt6dBtWI
	 57vE3OIdgrYFPqo++QJnuzdf/N6zwEDEcXREEwUbSQTJl/i255tlopHuqAC/b9vXTt
	 PerV6lb57pQr1G5tC8r8bsX4BPcSdsi7Ix2fvIQcNXzEZxFmYlDMZt4gb4T0vmMMZA
	 2zb1I4N9v4kvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABA7C616CF;
	Thu,  3 Dec 2026 10:05:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 050103DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:05:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D83C985F48
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:05:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id myjUK-dlvLeK for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10E1185E96
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.169;
 helo=smtp-8fa9.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=A6dCNFNe
Received: from smtp-8fa9.mail.infomaniak.ch (smtp-8fa9.mail.infomaniak.ch
 [83.166.143.169])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10E1185E96
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:05:21 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jg95g6f8ZzrfT;
 Thu,  3 Dec 2026 10:57:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796291831;
 bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=A6dCNFNemtMZGDEppGPk3sCwivdJ0g1vxx00S5K7xEQ/Ouf+Q2ZMq34XRo6hJfAvw
 YywkABOrEggcU33u6J7pGSHswrGdeMi1Jful7lh5ix/CSjyS0OouHJbKJzYENkAiHr
 FagFzecehT/pXPhZfenW6ZImIzfWPG0u3iUYmJNeMU+vsjjFrDamtjdaL0KXzM+XJY
 NLgu/jtGP9WGrfIqC4pOP+Vooy1+OPh02GPxMQ1aIGDcdlFHxxdawupjC/JNE2yWi9
 LwhyC6xgjLhthFuFwmwqTHfvFpFbjxBvadWaC2oaxqxsDRjnnku6UYPdY0ugpFnVsX
 KbFV19WtWskKA==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jg95f2VCnzVMg; Thu,  3 Dec 2026 10:57:10 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 10:56:49 +0100
Subject: [PATCH 1/4] lib: aes: remove unneeded OpenSSL engine header file
 include
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-openssl-no-engine-v1-1-bf7928ad90ac@cherry.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
To: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org
Cc: Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Nothing in this file makes use of OpenSSL engines, so this header is
unnecessary and confusing.

I'm assuming at some point, OpenSSL will remove this header file
(OpenSSL 4.x doesn't support engines anymore but still has a stub header
file), so anticipate potential breakage by removing this line.

No intended change in behavior.

Fixes: 7298e422504e ("mkimage: fit: add support to encrypt image with aes")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 lib/aes/aes-encrypt.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/aes/aes-encrypt.c b/lib/aes/aes-encrypt.c
index def33a3b3248..1d3a74fd16d2 100644
--- a/lib/aes/aes-encrypt.c
+++ b/lib/aes/aes-encrypt.c
@@ -16,7 +16,6 @@
 #include <openssl/err.h>
 #include <openssl/ssl.h>
 #include <openssl/evp.h>
-#include <openssl/engine.h>
 #include <uboot_aes.h>
 
 #if OPENSSL_VERSION_NUMBER >= 0x10000000L

-- 
2.56.1

