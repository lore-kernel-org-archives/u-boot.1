Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC50606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e7m4znTZ;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=dj4rJHZ4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5433280626;
	Fri,  4 Dec 2026 19:12:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YkaXKbwjLEuz; Fri,  4 Dec 2026 19:12:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A622E81FBE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411573;
	b=Beo2Gpd3Vvxcpe2/FGG1ZYTCSSAme/+5zh/K+Ija0UbV3S2qH/FCNgT0n9ecOkWe0lD6
	 qlEbRPQwLXRqm4FDuznWzx1UoLzqQ+BQOj/tDEzBpZHFw2sTwvopIWoj9QpqAocgP0+xW
	 AymD204wEC4ZRQyxxXQFdbJ2qP4nPBeB1hlpOFmStffP+lz0vHeXXsZ98kTkGFU0H71gY
	 NKoskbxtYdmPFdrc9SYv9Px2MqKxv/oXs3CKdYWZK4aptQcGVzwJUdnd5HYtneDZ+t7yD
	 J6FRkZZ1kixK2Z58/exL2zJMthtCy98zEibjdlfH8xPnU8RWxpyW6v9lxlM3Z3kKfng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IF6qfAqg64984D5Cji7csVgwL62xKlWLT7aWLYPXknA=;
	b=rDlKxScJI+HkoFdyMtiA/EwLHN4yDswy2UGwS01BA5ceHuYL/zRgWBKVryCMvXuTthoz
	 YPuo5uK5pn3GJpiqoCIZAQDFlHmcI2Gk37JxT111Ok/FKzS2/RidS6RzC7h6TAQvvOlGb
	 qo8j4z0LivvGWnkB7GMqW3Go64KoqDT8AwsTM1nplzt8u6D9xsRo5swlSE+2x8BYy28Zc
	 CH7ywMeEpAvFbJsXIn7gikr7fys3izy1AktBzFNPG9XOeyqFCHb/VPzExaYTkDQLLqFjp
	 k++ET5CocXrYTVFuq5AbaHsVJUfsD+adptsrW5jvcQM37TMutSLngIyRIKGd0vBmM+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411573;
	bh=IF6qfAqg64984D5Cji7csVgwL62xKlWLT7aWLYPXknA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e7m4znTZ6bwTG7mMl3LLN2U565dPj2e8yaMJaBOJVjZFtjn+7mBPwi6W7oHteXNi2
	 y+bTZCcyIFh3m3YdUuVb2/X+WypZHF8eYol7NL+POvLgDGAgeIl6FRX74bT/qacMmq
	 WvZoJepmhQWtCp2L/OvrKWNXvH1O2meFUtz5CShHXrLlNVJQnWiTXC1597zw62udFQ
	 02ffCEoKDtjCZQVWpxi4R0mJ6sexxYVf93kokVi2g66zM5cQLWTYWDCBvOk+kcftO/
	 8aTnXOXWkL1JI+weDlji4xJoJnvpi58yHjLUXNe6uBE+8IMEZp+hk49+5ORmOS7Noo
	 TD9QREUTv6vVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A622E81FBE;
	Fri,  4 Dec 2026 19:12:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DD2E99C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C3C4B607EA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_37CMru1YTb for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7706560679
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.125.25.9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.9;
 helo=smtp-1909.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=dj4rJHZ4
Received: from smtp-1909.mail.infomaniak.ch (smtp-1909.mail.infomaniak.ch
 [185.125.25.9])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7706560679
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:48 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh1NG4DJ2zZYP;
 Fri,  4 Dec 2026 20:12:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796411566;
 bh=IF6qfAqg64984D5Cji7csVgwL62xKlWLT7aWLYPXknA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=dj4rJHZ48q7CiL6K8MfXHdx1t52u87MpoAGsRg8G2lrenhb/Sk70RKVyQGXYFacwL
 u3HnxSlMJ9osUAq6aehulVirzm90/+CMXjfn8IlHsTr61Y+vrNL1xdOPyJwTAgSazR
 tgjCPWPn9lYj0ycklHlRso5V5lqBvy2r1WvqWebhtLvanszbsd1vxByrfguOgNwqxA
 uJlg5hyEWamSS3xX0xExcEpEuowCrQCW+ULEG7p/FAlsrGPlhM4XMfatvTNn7/+6mv
 hqVP/0FNBe49qPyVmiEsuAUxxIwfc8ArP9mWKRVRQepJMHl9jADCAzs3dl91Gx1fW6
 GzsfCzjlyF0XA==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh1NF3MsTzwk4; Fri,  4 Dec 2026 20:12:45 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 20:12:27 +0100
Subject: [PATCH 1/4] CI: Dockerfile: add opensc for pkcs11-tool binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ci-skip-fewer-tests-v1-1-73888fc35b8d@cherry.de>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Commit e73443167be0 ("test: binman: Add test for pkcs11 signed capsule")
added a dependency on pkcs11-tool binary to run the
testPkcs11SignedCapsuleGen test but forgot to install it in the
Dockerfile.

./tools/binman/binman ${TOOLPATH} tool -f missing
in the GitLab CI/CD takes care of downloading this package, but that's
unnecessary when we can have the container image already have it
installed.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/docker/Dockerfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index 187320c26d59..598c0688ae8e 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -119,6 +119,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	mtools \
 	net-tools \
 	ninja-build \
+	opensc \
 	openssl \
 	picocom \
 	parted \

-- 
2.56.1

