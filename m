Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EC3606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 22:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s1EAcmCl;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=n9SkWd1y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B0A86066A;
	Sat, 19 Dec 2026 22:15:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ozf49lgwPlcH; Sat, 19 Dec 2026 22:15:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D89DA60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797718506;
	b=UYsMzT6WjocBcg4bkP04eb1qtJt3ji3g/uW3iXePhePUp14UyVk+E+SJUwTGNYxXV4W7
	 XwOGSSWwHASRF5ysVyRyfE6wWBvsPluUqIrUqAKtgWj5w+SEYTt9pEHublWEtmr5+lLsb
	 sQ12Zscspc+EM+NgNcV72rmTADX5RPj28VodBln6ukQiy4sFx0wdcFsYgx+wxYLWpctTK
	 q5cr0328xnV4AIp+rKZ1T0MyXJ2Y27aE+s5RR+tkv+fN8GiEgBlDI+xPy2oQdXT7zcnPL
	 W8JtkGEjjCQpa+zCcYv+31vT3Un64XltGjaUiU9lgNghhIKWb0//AZ0qzzzprzTz1Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KcleYwk55kHyRjFM/x6bM3NVuMxYiem6Jk5RdTX01i0=;
	b=eh+UNlL1GcBnO9dQKFt9oMSqL2Vr4xCOd6JS2u9ejU1bS/Y2uit4Yeic4qZ8Wzymwc5x
	 6SU+tSxiGZBpwMFQF1Q7E/+ld3tuKL+f2A+yis3Hpz6hW8g6feMg1A+WRq814w+cVFzzT
	 ZXvWl69wVJllITAqXPZKpPIkSSD4m/lr43gKwCE9q1mfxy2xMDqQXsKQeFRrjW00jXJwW
	 1Jz1J+AsvuJbi2gx6gbkI4z+Ju4pfsuTGnox4nx0viHwunQjPLtflUt+txtgsP8fsKyjs
	 He3yX0FXiVU/inoOm4RZOOk5tY2Q5/5qVqUNDsEWWueKWj5fEx5xEPC2hia3+UUMFzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797718506;
	bh=KcleYwk55kHyRjFM/x6bM3NVuMxYiem6Jk5RdTX01i0=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s1EAcmClz3yfYpVKvnCtwOH3g+tejMtMKXxSn+F8xQJ2FnssalRsRuWKnsCUAW1hu
	 U4e7EBK3neICjud6v0QDUYiyANDw+GKGCiHRzKsFBNtHIo6jDnQRtac/lCAUm6BvN9
	 4z9e2pMVXkdhUq5fMZeAsbWko481jQYb8vYbupdKpWeRRA2z4fC/Gr80ltDflBZWO0
	 SktKxkGLGQQbVI3MeSpUX9EqOkKlSuSBQso2sPzGrDunc9cpRaMG5uzV5nRGHPzR7j
	 jojWFE9h3Xz/YFiCQYT2RG7Sqf1N4UUfMNIbztg3WzpeicLahffRDw/2Oe9Rj3LCWa
	 ixUM/ym2dyDPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D89DA60661;
	Sat, 19 Dec 2026 22:15:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 44082111
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:15:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 35E6840B67
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:15:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 746hqBxyyM3M for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 22:15:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54C9E40B68
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::8;
 helo=mail-oo2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=n9SkWd1y
Received: from mail-oo2-x08.google.com (mail-oo2-x08.google.com
 [IPv6:2607:f8b0:4864:31::8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 54C9E40B68
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:14:59 +0000 (UTC)
Received: by mail-oo2-x08.google.com with SMTP id
 46e09a7af769-86653f6990fso153647a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797718499; x=1798323299;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KcleYwk55kHyRjFM/x6bM3NVuMxYiem6Jk5RdTX01i0=;
 b=n9SkWd1yhSq0TnwBmw+uRtyIBGsmkAr66yds478yqauZE0T4swTWcLcv6dgGOEjLMc
 Oyq84CxCVQbBelqKAY7Z3gk7qk5tB1Dsgwzk2KGe7c4s1ZxQ0K06n9fPR/uc5aYtfPr7
 /lC2XzSPWcUBz5819rchwTOBOjoTwWnmNN1X0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797718499; x=1798323299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=KcleYwk55kHyRjFM/x6bM3NVuMxYiem6Jk5RdTX01i0=;
 b=nlVdzHzK2iHmlDaPAsHl0pFcdBroJoVIbSydEY5nQCSuUhCs6OxuI5ptZj+zvDDTfc
 XTC5hq7DzSrx8YVnjlThjEZ8XnKeBm9DT1OBb2ZcprWy6p/0m6mM8Fenif1UqtzM04rJ
 cnhb6oCXM8X6O2Tt2OHPTF9ypH35Zxts1ROVHHlYXgOQMC49sneJJ7BgSbVW9+QNLswI
 Y6O89Xdz4kxd1doOwhfSBl/QripjwP+rU00h1U2ojHSHIuupKctGRLpcb4gp1/zL4l7F
 3Gqtzgrmuw3ID6JBRFgGCwQbpTfQ9Tf2cwycSUlhvwsEukmvc1urR21uwtU6H9jsva3m
 vr8w==
X-Gm-Message-State: AB4q+uF7XALNmhCJ06eFP+auJ+Pj2pBXbDfFne4JJ7NyIleGIjvNesXd
 czJ9EF/NgKI9M6ENy45bDJ1OusDGqugNBbQvZiqf9DaDaIThncR1si9PeEUa+lkVGco1c5dqhc6
 VSEoMZUbwGLbXVl4=
X-Gm-Gg: AZFdTZfHVhmqkth9rpr0Z1W3RdP6ArUoBCzdDlm3OwQ/dFm7UUfryU1TsJqzTzza0Fh
 fEdDwP+Ib2s8P1qeYpPjecx4Q3a9MJzoiExCqKEEkcvAz7joTX++MMMHC0OkfI6VLrCHkb/gNXj
 KMkfQLKr2RB2POqyNm5uWpmnwp7EQwjoRa8gbgDwxfKOv7lpn92L5p4shjxy8Jl7mkerxC98dFH
 mgaknCFDZUPkZdmm2ypb5apmAUDhX53fbiKA5IP9a7VBI2sjJA0DQdMKyJ9fYNx/ZbLEVBL9/NB
 NDTKNLEGTC2QVDo0UNcpeuYhVm19xGTYXvGuB5yK5MgdNS+/e20vCoVCWrLrZulwpGTK7xwih8h
 QRvD+xgeDP0TM/mRVwztZIg5x2QSKSKSN2VXfM9AgJat4MvpGQpSK3UGFZGw8Le+UBJrXpU4EvP
 hl0YVrQqqjSlTcjplpqOrWmCtPq13c9nVlI7Swy19si5R/VkVD5od5PHchzleU/U3uRIsXHL1te
 Jn0ALiL4dI7f/YsHFYjPCVOJkybDswAyTkCWGmHNB5jLueJdj/KKqAJKZ+W5drVPLi+huUCl0Aq
 mqA+4mpN2gYLEawEKnllKGx/yJLeAZeMpCNoKnR1JS1AAz6iVY/LRX+LGk1iXfZX8XS/VoDGJ/N
 UnUgbYphnSQhoAvOP2u5durjfmq8r7QfIvqMjD5b+u7CuoTbJVUcJMaUVh0yN7EaxgCMWEqw6ln
 GPH1gr6DOaDgZRRIaw8PtRznHz3Ejan+2ahO/RDd7sOflJvM0Kpd3lK8cJLXvY97LF3wBq8es6U
 KLN
X-Received: by 2002:a05:6830:448f:b0:866:3fcc:b022 with SMTP id
 46e09a7af769-8664ba39c50mr2221086a34.6.1797718498935; 
 Sat, 19 Dec 2026 14:14:58 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d21cd6fsm3014110a34.25.2026.12.19.14.14.58
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:14:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 2/2] Azure CI: Consistently use "set -e" and not "set -ex"
Date: Sat, 19 Dec 2026 16:12:41 -0600
Message-ID: <20261219221453.2285884-3-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219221453.2285884-1-trini@konsulko.com>
References: <20261219221453.2285884-1-trini@konsulko.com>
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

In some jobs in the pipeline, we run "set -ex", and do it partway in to
the job. For consistency, change this to "set -e" at the start of the
job. While this drops the information that "set -x" would provide, as
each step is executed, this is something we should be consistent about
both in all jobs and CI environments, and currently are not.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 .azure-pipelines.yml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.azure-pipelines.yml b/.azure-pipelines.yml
index 8d86a6f9537b..14bdddb196cb 100644
--- a/.azure-pipelines.yml
+++ b/.azure-pipelines.yml
@@ -130,6 +130,7 @@ stages:
       options: $(container_option)
     steps:
       - script: |
+          set -e
           # Configure git
           git config --global user.name "Azure Pipelines"
           git config --global user.email bmeng.cn@gmail.com
@@ -145,7 +146,6 @@ stages:
           export PYTHONPATH=${UBOOT_TRAVIS_BUILD_DIR}/scripts/dtc/pylibfdt
           export PATH=${UBOOT_TRAVIS_BUILD_DIR}/scripts/dtc:${PATH}
           ./tools/buildman/buildman -T0 -o ${UBOOT_TRAVIS_BUILD_DIR} -w --board tools-only
-          set -ex
           export TOOLPATH="--toolpath ${UBOOT_TRAVIS_BUILD_DIR}/tools --toolpath /opt/coreboot"
           ./tools/binman/binman ${TOOLPATH} tool -f missing
           ./tools/binman/binman ${TOOLPATH} test
@@ -164,6 +164,7 @@ stages:
       options: $(container_option)
     steps:
       - script: |
+          set -e
           git config --global --add safe.directory $(work_dir)
           export USER=azure
           python3 -m venv /tmp/venv
@@ -179,7 +180,6 @@ stages:
           echo "load-plugins=pylint.extensions.docparams" >> .pylintrc
           export UBOOT_TRAVIS_BUILD_DIR=/tmp/tools-only
           ./tools/buildman/buildman -T0 -o ${UBOOT_TRAVIS_BUILD_DIR} -w --board tools-only
-          set -ex
           pylint --version
           export PYTHONPATH=${UBOOT_TRAVIS_BUILD_DIR}/scripts/dtc/pylibfdt
           make pylint_err
@@ -252,7 +252,7 @@ stages:
       - script: |
           cat << EOF > test.sh
           #!/bin/bash
-          set -ex
+          set -e
           # the below corresponds to .gitlab-ci.yml "before_script"
           cd \${WORK_DIR}
           git config --global --add safe.directory \${WORK_DIR}
@@ -704,7 +704,7 @@ stages:
           BUILDMAN: $(aarch64_catch_all)
     steps:
       - script: |
-          set -ex
+          set -e
           # Setup venv, perform build
           python3 -m venv /tmp/venv
           . /tmp/venv/bin/activate
-- 
2.43.0

