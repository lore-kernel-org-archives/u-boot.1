Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF2F606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BYhlstT4;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P26Tz+rJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89FAA80F6A;
	Thu, 17 Dec 2026 13:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TkuO1Tzs7Ll7; Thu, 17 Dec 2026 13:31:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B64A1810A5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514301;
	b=OokxoSEL8v+bxtJ7MyOu8a5FvZUylrXKy9WAamsMvERoMqU2Re+9G5XgTvpesieeIsL8
	 75O2Ic3kAwpg+LjBrO7+27vrqySsoNSvOVuvVTyfRb6ZD3rx9Igg6ud66N4A8wOXxMueB
	 P4L+9z0ol+qHVRpMx1VFjoX407gm8FuqvDTQWRQeWZAwvrHHIlFgh673eeNOJOuzDF7T8
	 eHb1zX/4DsiB9PIyJMWOxMQ9EAsFEyTPUn6fHYussSeqrfAC85CI4mAH00pcWe6KNBepK
	 g6xj4upvwvSUxAtm62dNffMs6QOMcjS1xESdNzhgFzaN8O3hVLJ4ElAOMEs+ms+N7dA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=j8UNvQXjCdxI7VmqQmJPxkhagJy3sfJPr3S+hWMmRac=;
	b=ijypsfO4iyyGrRdLjFGg/0yIgi8lTwLavRdetlWD2OPJQyHYRuoybiFtGlOUdEicaF8S
	 49580Zdxh4P82+L5QpCqyEGyYvRDtOLWnUjOt4PCBgIc4rM82vGqO5FTilYD6kmuYnHkp
	 y/6Ssg4Hb3Zwgk/pQWpizhML3JvsidgK8LKCne4U2NPFeKpEISpM6G/qlVW/ArvynSNMs
	 tMYzHv2f5yNLTSCIMpSFssMLZeSWwZc114Olj080ZZJWDsUTEH+1/gLcoaPqsvHew+4rZ
	 xUELkyz/zYH+lJh0UYUX3QR/WY+d9Zz9aRghClKcoLqP8hDEyT4pN2rjxiI3UlzTFgA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514301;
	bh=j8UNvQXjCdxI7VmqQmJPxkhagJy3sfJPr3S+hWMmRac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BYhlstT4EKlNO7CkneYd0rm5LKpXZ5NyZUuodL8iP/iK4XqKS0DgB/vNtNZ0tVdEo
	 KWEAzSvLajimhvOilw4WLpT+m3xxhV2m1T/MohOZeNFDSHYbYzNyyI2PDk+7EERovZ
	 HzaWmkyM/aIeGi2Jm40ZDv6qnNLufF8qc6U9F6kyEq2wc3t1HvXtqQCo+EC5u5dcFD
	 V+9A8vxs5G1r21F2tqalkHBsYlZ2agXqLiW9BlQx+0lQv8futjdXcaP9ss6YNaGZcv
	 sBLI/kD57IQLTaUZZPDq+8W+k7cXiu/xF4pT279y2tPB2nDcZTjmnFypLgzrwD/E8f
	 aeaWoP0C5J/mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B64A1810A5;
	Thu, 17 Dec 2026 13:31:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 90404E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 76A1140F89
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PkwxdY1uhgwQ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7279940F81
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::531"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::531; helo=mail-ed1-x531.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=P26Tz+rJ
Received: from mail-ed1-x531.google.com (mail-ed1-x531.google.com
 [IPv6:2a00:1450:4864:20::531])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7279940F81
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6c413d32a29so101690a12.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503843; x=1798108643;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j8UNvQXjCdxI7VmqQmJPxkhagJy3sfJPr3S+hWMmRac=;
 b=P26Tz+rJNkzSjpr8GHNSj+92YoQbznsOiiQ5pFdmSRYXOBgJIz9E0yFJVKKGkw2mMi
 WKW+f6rRayMAKTz3CYsyd0oBMd2jcmmYPKLjkC/vUBZWFreDjv+iksCfi/vk+uAlWJvY
 UN0KY/b7r+J2j5hrfqFGpWpm4+OkesH7ygRPcVW/HTvU6BqSyr3rs9vjVtY6janXIUQd
 ptQmb5rnKYSSPWkZig8S2azMAuLjIvLP+wLqXztg0TEmCjajg/TtwNsegR+ZeN7p7Ag0
 ZGvYr0wJNqos4iPVgZX67+6dgKihio0BuTIcOiQufMup+qC/u6hr+bf/oHxob1D6z7P/
 nqTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503843; x=1798108643;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j8UNvQXjCdxI7VmqQmJPxkhagJy3sfJPr3S+hWMmRac=;
 b=vx7ulUM+6hhpMbx4lnjUDcYBaM2k0qQoZpbqdYpvjM1Iz/dsPLgda9sSi24YJNctzH
 HJAd+medu9WY47B1ubnkSk+Vg0VK9YP0YZXU6qvv+RphNd62mh0VdDKnRwBIMVeo4fC+
 j9SCNLoiNylma2v8ffuwHs07tK2YdHSKmra6dUUmntBb5yoTJf2ne+Xj8soLcVyhpoCo
 xO77dHegolDDf/yov1bahN2msdUnWZcJsE0TeYqAs/E0fiiit69j81sXv9tjWV0jJDuz
 jIzAy2yovm3hjSlJZcXJj78IG90X2LK2GTFWRdwKIkjfFe0DCf4bmU+TdHRflXGr0xY/
 cltw==
X-Gm-Message-State: AB4q+uFpxQL6J5/z/FZDC37bFPsKJRZO9OpFYA8AHSQKT9VfH87VlWo8
 vstha00bqHmWgg3PbAkCCHe1k196xfNnHw9onXO5WCWZXn4GLw5wrxnxLmbRLIef/3/yoeBz/W+
 CE8JI
X-Gm-Gg: AZFdTZfa0+HyLzTEBKt+f8SyvxZVprZrrEl8+vqXBXzYSzBtJF9UJDEbE9N5LY8mfZj
 idmdGpj9JX5pyKl9x7N0b6DcNjAq700cHSHMa42b1e5fDBijQD0OwfYB4KuntQpjkQY+aqIIL2x
 M0pUWM3fKiMT8hoYk5TzEQNy7tSyHrs7kRuPzI5F4bq1UuYKtUpdU7J/tNUqbSzG8pUgPeV9m3d
 KWn2eC/EjIen+icY0MSM0YXB6m9miO+JONwwgeV1wQTsCUZ1mDeHy9DTlEgUvcBvmJjQFKI6sSv
 fxskf5FJTpzbsMfwdMYkEpCuH1LIpJeqqI6MXWloLfKm+eg5NtKFGEpmLGew5NjG0bg0yY9L3xT
 XQvurwCfK4ZtFAR1harLoCYxDcREs33onYFjPEnqKXoQDoskw++hdsvmSrEcHnEo9l0F0tep0sS
 fuS733bwygChawajX9QS/Iu4zdtsAQV5LI0wLvyYI5wvoTxJtCmjFPdr5clfYYammzkSciXnq+v
 7BjHf9raXnE6avIExV3r7i3eIftS8MLGjMS1oHABe+nQdrpQsb5imxXYPUUy4+Zio3V3PKiz0Df
 cgf17g2lIL3/Aq/5dlJQM+LPZZv0v4/2b1vJ/wTu9Xx12QVnvoPzy1xLAEHtd2M6YkafuEJrJ1n
 c4RxMe9aBqQ==
X-Received: by 2002:a05:6402:c295:b0:6bc:ab23:7000 with SMTP id
 4fb4d7f45d1cf-6cb31bef9b9mr794646a12.1.1797503843291; 
 Thu, 17 Dec 2026 02:37:23 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c9986661cbsm1586366a12.5.2026.12.17.02.37.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:22 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 15/16] lib: mbedtls: add the Python packages that the
 build needs
Date: Thu, 17 Dec 2026 11:36:52 +0100
Message-ID: <20261217103653.2814395-16-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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

The next commit makes the generated Mbed TLS files at build time. The
scripts for that need jinja2 and jsonschema. The CI image has jinja2,
but the CI jobs install their Python packages in a venv, and the venv
does not see it. jsonschema comes from tools/binman/requirements.txt.

Add lib/mbedtls/requirements.txt with both packages, and install it in
the CI jobs that build U-Boot. Add them to the package list in
doc/build/gcc.rst too.

tools/docker/Dockerfile fetches the requirements files from master to
fill the pip cache, so it can only use the new file after this is
merged.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 .azure-pipelines.yml         | 4 ++++
 .gitlab-ci-sage-lab.yml      | 2 +-
 .gitlab-ci.yml               | 6 +++---
 doc/build/gcc.rst            | 5 +++--
 lib/mbedtls/requirements.txt | 2 ++
 5 files changed, 13 insertions(+), 6 deletions(-)
 create mode 100644 lib/mbedtls/requirements.txt

diff --git a/.azure-pipelines.yml b/.azure-pipelines.yml
index bff895462658..3646d5bc052d 100644
--- a/.azure-pipelines.yml
+++ b/.azure-pipelines.yml
@@ -135,6 +135,7 @@ stages:
           . /tmp/venv/bin/activate
           pip install -r test/py/requirements.txt \
             -r tools/binman/requirements.txt \
+            -r lib/mbedtls/requirements.txt \
             -r tools/buildman/requirements.txt \
             -r tools/u_boot_pylib/requirements.txt \
             -r scripts/dtc/pylibfdt/requirements.txt
@@ -167,6 +168,7 @@ stages:
           . /tmp/venv/bin/activate
           pip install -r test/py/requirements.txt \
             -r tools/binman/requirements.txt \
+            -r lib/mbedtls/requirements.txt \
             -r tools/buildman/requirements.txt \
             -r tools/u_boot_pylib/requirements.txt \
             -r scripts/dtc/pylibfdt/requirements.txt \
@@ -281,6 +283,7 @@ stages:
           python3 -m venv /tmp/venv
           . /tmp/venv/bin/activate
           pip install -r tools/binman/requirements.txt \
+            -r lib/mbedtls/requirements.txt \
             -r tools/buildman/requirements.txt \
             -r test/py/requirements.txt \
             -r tools/u_boot_pylib/requirements.txt \
@@ -705,6 +708,7 @@ stages:
           python3 -m venv /tmp/venv
           . /tmp/venv/bin/activate
           pip install -r tools/binman/requirements.txt \
+            -r lib/mbedtls/requirements.txt \
             -r tools/buildman/requirements.txt \
             -r board/qualcomm/requirements.txt \
             setuptools
diff --git a/.gitlab-ci-sage-lab.yml b/.gitlab-ci-sage-lab.yml
index 28737ae161c8..a4510222e9f1 100644
--- a/.gitlab-ci-sage-lab.yml
+++ b/.gitlab-ci-sage-lab.yml
@@ -22,7 +22,7 @@
     # Prepare python environment
     - python3 -m venv /tmp/venv;
       . /tmp/venv/bin/activate;
-      pip install -r test/py/requirements.txt -r tools/binman/requirements.txt
+      pip install -r test/py/requirements.txt -r tools/binman/requirements.txt -r lib/mbedtls/requirements.txt
         -r tools/buildman/requirements.txt -r tools/u_boot_pylib/requirements.txt
         labgrid==25.0.1 setuptools
     # Acquire and turn on the exporter.
diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 9d04bc2e8724..33f6db61deba 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -57,7 +57,7 @@ stages:
     # Prepare python environment
     - python3 -m venv /tmp/venv;
       . /tmp/venv/bin/activate;
-      pip install -r test/py/requirements.txt -r tools/binman/requirements.txt
+      pip install -r test/py/requirements.txt -r tools/binman/requirements.txt -r lib/mbedtls/requirements.txt
         -r tools/buildman/requirements.txt -r tools/u_boot_pylib/requirements.txt
         setuptools
 
@@ -150,7 +150,7 @@ build all platforms in a single job:
     # Prepare python environment
     - python3 -m venv /tmp/venv;
       . /tmp/venv/bin/activate;
-      pip install -r tools/binman/requirements.txt
+      pip install -r tools/binman/requirements.txt -r lib/mbedtls/requirements.txt
         -r tools/buildman/requirements.txt
         -r board/qualcomm/requirements.txt
         setuptools
@@ -219,7 +219,7 @@ Run binman, buildman, dtoc and Kconfig testsuites:
       export USER=gitlab;
       python3 -m venv /tmp/venv;
       . /tmp/venv/bin/activate;
-      pip install -r test/py/requirements.txt -r tools/binman/requirements.txt
+      pip install -r test/py/requirements.txt -r tools/binman/requirements.txt -r lib/mbedtls/requirements.txt
         -r tools/buildman/requirements.txt
         -r tools/u_boot_pylib/requirements.txt
         -r scripts/dtc/pylibfdt/requirements.txt;
diff --git a/doc/build/gcc.rst b/doc/build/gcc.rst
index 16afe292899b..1a85d9dba7e1 100644
--- a/doc/build/gcc.rst
+++ b/doc/build/gcc.rst
@@ -31,8 +31,9 @@ Depending on the build targets further packages maybe needed
       libgnutls28-dev libguestfs-tools libncurses-dev \
       libpython3-dev libsdl2-dev libssl-dev lz4 lzma lzma-alone openssl \
       pkg-config python3 python3-asteval python3-coverage python3-filelock \
-      python3-pkg-resources python3-pycryptodome python3-pyelftools \
-      python3-pytest python3-pytest-xdist python3-sphinxcontrib.apidoc \
+      python3-jinja2 python3-jsonschema python3-pkg-resources \
+      python3-pycryptodome python3-pyelftools python3-pytest \
+      python3-pytest-xdist python3-sphinxcontrib.apidoc \
       python3-sphinx-rtd-theme python3-subunit python3-testtools \
       python3-venv swig uuid-dev
 
diff --git a/lib/mbedtls/requirements.txt b/lib/mbedtls/requirements.txt
new file mode 100644
index 000000000000..a5e6d73c578b
--- /dev/null
+++ b/lib/mbedtls/requirements.txt
@@ -0,0 +1,2 @@
+jinja2==3.1.6
+jsonschema==4.23.0
-- 
2.53.0

