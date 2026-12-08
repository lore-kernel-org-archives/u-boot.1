Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E9E606A685
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 17:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ENogqSkD;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qvAbhty5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 871B680D2B;
	Tue,  8 Dec 2026 17:33:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bQxDQuhJ5dKW; Tue,  8 Dec 2026 17:33:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8390680C33
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796751211;
	b=OiaFfTQ9/v4sxfWFKlnF7D3MbAfUe9MFxSlMfx3pIBb1zQQ/Q9amOa+DSJv/OosttujT
	 dd2IOLvu/pAycYJGlZY4wEEcYKT/8EwADCIbD2U69DblagBsAfZuiMP7eLMEAyHGY4hT/
	 dPIQSMfcbW61p+kSvh/USYBr7GUkGicRzVIbqK2SlAWT+MKbyHm1xVKP4jnNybQWh4QNr
	 P1Fm5vMlgwpqK8YKQPanCPafgfCArFY4y9yboG3s0/ZQscHKdxdqE+Cx/aJmcdfc5J0eE
	 1hQbX7RQV4bMKJuraNxwGjDsm3tcZ02ohQUmsCvRpEnGE49zD7v0HkMJUUVYC5RamFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796751211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=S33Sbi2ANHPIWsFxyqjEUKReniMFwsvuja/A2VegnMQ=;
	b=jUjDIGyYhY5Z3Ho0El4esItl1hSRik00rLsG7NBmZGR44dbsX59SVWLsey+19hcAWVxS
	 kK58xp7xDzGvQq9CPOye1MuajD3E6/E0laDfhI9gzjhz4TJXHbR8OSmUUZgLqBfqy0eQK
	 90AzfIapejCdyYcYto+9Utec/6E3oHMoriE+PAutPiAjDGAtx8N2UawgJKlWWzj0EC+Ja
	 gWS6qBY2LX1qbT5eMvwp4hqLuj8xxopDcnPwaUpnG4E6NHXFjW1QF4P0lwPSz/Q7R+BDT
	 x3ftpkG/r2S3IOHBTELO2Aw0aO18PgzwLdN2OK34uuqQzY7iXn/PxCx8uwPXoBsraRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796751211;
	bh=S33Sbi2ANHPIWsFxyqjEUKReniMFwsvuja/A2VegnMQ=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ENogqSkD9tsPmxxV6x2FsGemha56QKWh5YQVj4JO45lCBnonePfZ4amE8ODwIdfeJ
	 I5ED+Cfa6p+lNeWbAIfnzt20qaCQpXt90ycLedZpct/GQpDLQ2SNQyVmEs7Dg8DzY9
	 mrAcHeOdNiwVl8aDE/0/qh1nIDb7XqWPfvl0gb/eiyCgRQtZ86TsBESaApoeMA6HuS
	 4jA6R/hHnlAssiVdqkqhHjVUvT3yPNsIBgJGpVBMqI8A31hLZMvIU+ychK5Q9ziNDM
	 5Kq48PNAANpa40gXIjsIGANztv1wy8dqP2hGFWI3q7evxarc3fMEKSX8ZHd11SaBNg
	 1aszXW/MB1fIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8390680C33;
	Tue,  8 Dec 2026 17:33:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 189E3325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:33:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3A59405CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8LcBQc2fo4uC for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 17:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D773405C6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=qvAbhty5
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D773405C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:33:28 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so42211975e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 09:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796751207; x=1797356007;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=S33Sbi2ANHPIWsFxyqjEUKReniMFwsvuja/A2VegnMQ=;
 b=qvAbhty5OG2AKjWIPdzAsXG4gb6FJ4WTSjViUgM+dYPCLQPfItb1nL9i2su0uTlS3T
 RSH83rNajYTvKon67xUN6HIm1dIoZi9vJvI1Q4Po0FIlcRxEtG6YO9mHUx2Bm5ewZSt5
 oy3XcWPjj7BS43Foq182YVbx6j9/da7Zdj7hJ4EG34aW20YR6bdpGnCeGodIzvFhara2
 zuIH24wc55dC20T6XOVI2UdHTpUoeqvjdvMgVUPbJryIqAskpiwKr3E/O5oBjAb5xb0I
 vrCVDP0ev9YpFYXJdfflUpy04sqEHMn2eRiiJAUqIUtASuduf5Y+/B3rS4K4v6RsSOeI
 R22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751207; x=1797356007;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=S33Sbi2ANHPIWsFxyqjEUKReniMFwsvuja/A2VegnMQ=;
 b=0ClRPrbD2bMtEvQBtNoGjd2PtaMLkr9PVQjv3f1qXflPT3T08tWjKcXPMH4CJbyb9y
 obRgQuppI9OzCFdcFfLVBwEk6+HyFF5ZDzfdVlTRBgLxD0lNwbWHCnCGel2QZ+Dn2UWp
 ArN35Py9iWuBk+f9pM7Xcf/dAWoV85Aujrjnd2Pd0NYdw+1IUkbyqLxH8pRqafkwhNQ/
 45paGGj+P0yTy32Uyx8aKDXXVj3cyOxCwYy16gBw1vgK+GVPQKasw89zkYbIFpD5kP0M
 VCARI/EwuKJ5RTbYdJMsqp/BYMc+HLYuntUiNLSp7B2rGtd03l2PzGoTZjF+Ou0lSFfk
 0EKg==
X-Gm-Message-State: APuU4Z9tdXdF0HMjI7zcOGgkfG5A1cNghZcR4TL2pC9gTx3e0mTaIafh
 A5cKiHLPxB24U54tmnP3TJfLooNer8HXCIFl+Z5rZrZxLGtUzCA0hZ9x2C6DMiDOH9OmaA71TV4
 vuBW+uGE=
X-Gm-Gg: AZFdTZcDUwqkZpKFSKzhRFbeOBoZ+ndbMGh8ClyzP+R7lMxK7DyeFYBIJ0kdWSXCony
 9Za64E5AwA6/MlcJ7fc6yijXRgsfuhJpAXipvwC+RV1xfoXy6eXcIOAP7zoJnS5z5+PrItWkj/P
 SqZaP9X0BCv5X7mBJQE/hEWG2lKi8sh18N70QE3vVjJjuYayv0pQC0gVGQ7IAv0oyl012rKQh4b
 SPkScOiuTWgnRoFGKJEK3m1fl9dZ4jed7F50A0cFm3F5b3IoNMcR8oxBUwO63PNT88mu06ztvVU
 HMxdJepumEqCp1dnERHTKyY3emIeIdKUHfpg+8xykg8Hd7NzmStKj7c/O3IWilBW7bYHw2siiLN
 Xs35mzkdZbFG7QjZvGMeaA6Fpjc5O3Hw0leNHA6OOmyNPcTsau7zsxOzqrVhGsJlVcNEAMM6sM0
 hJv+AEdeV1lC8no0SAMaQNGNaGyt3stdNVmsqRmbMRN/HS5BuXbgxgvhNfn6yTRxFVn5KXuPe4k
 VL2rpvUpv4yEuzkcEfbJGO9OIRd0iQeoXEHKkvW+Hcs7gHexYya7zuvtQexA3c8M/pc4Rz8BgUw
 ohW1iiuVnRvdUce3c1afwE4K161hAIbkvC08DPwqOONrkfzM
X-Received: by 2002:a05:600c:a118:b0:4bb:d8f0:20a4 with SMTP id
 5b1f17b1804b1-4bc0ed42ff7mr241955e9.26.1796751206941; 
 Tue, 08 Dec 2026 09:33:26 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:e631:1ac1:6417:ed71])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298ad849sm378017f8f.49.2026.12.08.09.33.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:33:26 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Tue, 08 Dec 2026 17:33:25 +0000
Subject: [PATCH v2] test: Add more tools tests to CI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-ci_more_tests-v2-1-84716cc2faf0@linaro.org>
X-B4-Tracking: v=1; b=H4sIAGQ/GGsC/3WNQQ6CMBBFr0JmbY0doQFX3MMQAu0AY5SaTiUaw
 t0FXLt8yfvvzyAUmAQuyQyBJhb24wp4SMAOzdiTYrcy4AmN1nhWluuHD1RHkijKpcY4l2UGc4R
 18wzU8XvvXasfy6u9kY1bZDMGlujDZz+c9Ob9a09aaZUhFUWedinatrzz2AR/9KGHalmWLzW8N
 CK9AAAA
X-Change-ID: 20261123-ci_more_tests-d466dd556282
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>
X-Mailer: b4 0.16.0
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

'make check' runs various tools tests that were not being run by the CI
scripts. Add the missing tests to the CI scripts so that CI will be a
complete super set of the local test runs such as by 'make check'.

Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
This patch is in response to Tom asking what is tested by 'make check'
that is not tested by CI. This is the simple answer that shows what
tests are not being run by CI. This does not claim to say whether these
tests are actually useful or not.
---
Changes in v2:
- Add ';' to end of added lines in .gitlab-ci.yml
- Link to v1: https://patch.msgid.link/20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org

To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Quentin Schulz <quentin.schulz@cherry.de>
---
 .azure-pipelines.yml | 4 ++++
 .gitlab-ci.yml       | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/.azure-pipelines.yml b/.azure-pipelines.yml
index ff6392439da..fd75172a406 100644
--- a/.azure-pipelines.yml
+++ b/.azure-pipelines.yml
@@ -149,7 +149,11 @@ stages:
           # Avoid "Permission denied: 'cov'" error by using a temporary file
           COVERAGE_FILE=/tmp/.coverage ./tools/binman/binman ${TOOLPATH} test -T
           ./tools/buildman/buildman -t
+          ./tools/u_boot_pylib/u_boot_pylib
           ./tools/dtoc/dtoc -t
+          ./tools/dtoc/dtoc -T
+          ./tools/dtoc/test_fdt -t
+          ./tools/dtoc/test_fdt -T
           make O=${UBOOT_TRAVIS_BUILD_DIR} testconfig
 
   - job: pylint
diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index b78f7a9775a..34958a680ad 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -235,7 +235,11 @@ Run binman, buildman, dtoc and Kconfig testsuites:
       ./tools/binman/binman ${TOOLPATH} test;
       ./tools/binman/binman ${TOOLPATH} test -T;
       ./tools/buildman/buildman -t;
+      ./tools/u_boot_pylib/u_boot_pylib;
       ./tools/dtoc/dtoc -t;
+      ./tools/dtoc/dtoc -T;
+      ./tools/dtoc/test_fdt -t;
+      ./tools/dtoc/test_fdt -T;
       make testconfig
 
 # Check for any pylint regressions

---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20261123-ci_more_tests-d466dd556282

Best regards,
--  
Andrew Goodbody <andrew.goodbody@linaro.org>

