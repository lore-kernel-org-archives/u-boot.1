Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F22606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bfCuX3MZ;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=glZtGHFA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 90A074052E;
	Tue, 29 Dec 2026 19:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VxaNu979jAeG; Tue, 29 Dec 2026 19:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 295914052F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798574080;
	b=eUgQgOqeWLQwhb+1WU+/uENOU6pslhwD+pp5aoEQzKbfTJim1n6/JQRkvAPZRFNTQVfG
	 OUYtDecDjd1eNvursM5ckmvCOPgwYuFz2/IdRQGrMEcToGduTC9yeuBKUIRx+5grvdgNp
	 qz2bXeq/ZUWN72hmuvEXwxwXmuijQr9ZIXQPZdk8DJpEo/XFX2XXIsbhs0tY+TRXqEU6Y
	 XOqI4R/eIJ+U88mxiyKyhCaG8dnLdC8PU/uJJlPauIyTFCpkA4dj190pW2OpBKDPn7Rvj
	 7JIZPga5GGry5BWj/Mzb8fyZU9IgCk6DKJF7sI24XPcoyYG2lq9SB034hXWk7ZPoXPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798574080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hcd0NMeXcscFBwCCjd1zRKS6QFht8h7in7lfqIAzTJk=;
	b=nOGIGOwMAcX72wTAfAdoAerhigiUE/pIJqCYZThD2BTTal+Yj1SnfTtgwaH1VKFQ7wm1
	 u/4v4iZ1bXsYl0quFAHu5fYMq0Nw0J7P0HuVyWywzsq0PzUgQPEyAvd55UKi7aZWmWRx8
	 lQkdhyoyNJdD3+/7Xl2IC1hNVn4XkFMoy/0zlMEezZlP3UFeJ/gscYyoyVCU8R5HQxjMu
	 kE2/vY+gfeC1Q2e14fDEFayNd+W7JfPyg6esENdAypOaWZCJMkqAlAhln7V09dXJbfqIt
	 MCF+dyD5An8EfoX4nMEKfLY3Kv9XS2goAGcn5+uip8RxK+QCUWI7Cu78S7sBaqPEIHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798574080;
	bh=hcd0NMeXcscFBwCCjd1zRKS6QFht8h7in7lfqIAzTJk=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bfCuX3MZafu+IH3SbEIGdUD63nWjNCNulL0PG04GdBDQBDJEFv8f32tr/uiBvGrbt
	 KKuCoRy7RNKbsp2TMNOlozdX463APB7D9sk8hA9t7SLmHPuWDg9ereY7xQwWG8Y/ss
	 CJQU9SKXLQu/4hHi8uf313A7g6qlnOEGVpbDqewhyCNNqFqydeW8vFsl97Eaw7Y77A
	 PVDsoQAxOo0E6ad0HcpFwdL3vYaidC2YC1jQnjXJ7jQo/y5XN6I6XFIcIFi4AsPRDf
	 gdlcuYNA4m80gm5CSCXz6GShMgYEa3IyAOa+sikePAYNSGeHuV3bgx+YI0EdYYiw3v
	 cY2NlruGEny8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 295914052F;
	Tue, 29 Dec 2026 19:54:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 95D0B49E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 934CB809A7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g2gie-8x83-L for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 96E7380879
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=glZtGHFA
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 96E7380879
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-48ed0b68895so4231991fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798574070; x=1799178870;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hcd0NMeXcscFBwCCjd1zRKS6QFht8h7in7lfqIAzTJk=;
 b=glZtGHFAhHZykIF1uZIt1vJ0cKCsgUzWG0KvKKflQwZ51IF/aHIArFXt51xn0wP6cn
 NFKPCrGD2rRQPtVaeMmbckQy7f+M+ToF5kB1AgBUTyZWugY7v3aB9ldzaf/V3NC22uMj
 8zcZSzMfo9GFvCy1y/zmC2QzW3uvryzPfm2SM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574070; x=1799178870;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hcd0NMeXcscFBwCCjd1zRKS6QFht8h7in7lfqIAzTJk=;
 b=ZhBqvUzlKcScB7GlrrMQIrTVYibFCq2U6XMbuO8rA2qKgXf1WySLWlxSPHi3ppjl89
 l8rcPMlkAJXDwmkdmUa+vBlXpUloevW8uXgmhUQrtcKrQ1FAOWBzs4zDch4n1lB1Nhfd
 fuku/itsbqFp5LZrShmvngLNbiSw5UlskmoNBOi2oqvLvklEYRJc34Xrrnb6ApjyxnVl
 nNcxewtAXjnYa/4JxtcJDR3BFevVL9NEZqEf4oD0vhjQxkHy7+XZcjKvHIHcHQlp8eC7
 0gft0YUo2ES7JMEjTQG7NGSofXaKNdqlmzQ+DhsPa1+dbnCqm/bPOGioL3Lfu0Zn0/gw
 4dCw==
X-Gm-Message-State: AB4q+uHxtDAXJV7pXbJTl0FqvrYgHzDxLNSfLWGAV6W8OCXMKqRyI4a0
 m9G4ubV83CrvzaKAclcsrH8efDz7L8Ag9ga1jQPoQiS8wKaw4mXOBvddCDkPa4XTc5+1RqumFz1
 SYj0t9FI3Iw==
X-Gm-Gg: AZFdTZeKfdYQwMjlfGqxE3ApnfxVqPm0LBzrnOYxBfsXBHpHkgA+ZA5BEPLgHKIxEF+
 46CBXPwv3BKlu7huC2Hjz3jnPFHLQM8gWO04f9qT85tAFVQNLPZE4cd3p1Sdkrk78gybn9ZuIm0
 5OBB6uCwXSF9Rh4zWl9cwkKqyWEiaLBCHWxhkNblLGlMTXavP4tCBH7n8FOrmVleC9RaN7Uwv9Q
 gsUMt3I9gU1FgguW3tMu3exDtR0k58MNoXce68r0dNbR6/gZf51a0g+8Gu35QYnAKJikIMlQ6jn
 RZP9Z7NwNHJMCfr0/Ig777YxbOZlajJElI2wChH8S1UaavSVgqfFv7j/wW7HziXozGRVfvbWIBN
 8xzOO+CRZIdy//MB6A1wURqomRQK+t5dse4n6I8De7jFtiZ1BapAVJ/wCHATURJXC03b1jZZ5EW
 lRay7Ldvb9xNGn9Ocevr/w0yJeaDfR5Hu49L27GjyVTG3g+lhnYZGD5kL3R4eA4P9sQ1x9Z8Lpk
 hRk0u7JKy8wG8tDM3dUqOziptuZciKnzJq762AMNI9EKDTn1An1BYfIv8+ILqL13Etb9TrOySWv
 lkssHCrNDtrWhHYu4/ILsXJk0sriSOpHiBi4kuTFnNxS8d/5UT8DW/b22xcDZFFJK3ejdqUV1Ca
 zwDr3/RfBicsq+M8dWsyddRI2Cw2h915rLnhAYTp/uUnStohLAGgYwTFARVqBe9BkMECxUhM/pY
 AW84CCmsXdf0WEAknUYmUIxCZFXWCRznbGV+M18dhhVDg8BcwgCzuMyAnaNcLdrHfbXa+C/0dOH
 Ude
X-Received: by 2002:a05:6871:3288:b0:50a:8d1f:5077 with SMTP id
 586e51a60fabf-51a77c09033mr20628398fac.42.1798574070310; 
 Tue, 29 Dec 2026 11:54:30 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-521d45e3e31sm15730090fac.16.2026.12.29.11.54.29
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:54:30 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 4/4] Gitlab CI: Support building CI containers in the pipeline
Date: Tue, 29 Dec 2026 13:49:26 -0600
Message-ID: <20261229195424.4023286-5-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229195424.4023286-1-trini@konsulko.com>
References: <20261229195424.4023286-1-trini@konsulko.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build our normal containers in CI with "buildah", as the Gitlab
supported way of building containers in a pipeline. The requirements for
this are documented in doc/build/docker.rst. In short, once a developer
has configured their Gitlab project to have a PAT for working with a
Docker registry, doing a build with BUILD_CONTAINERS set to "1" will
build our CI containers and push them to a registry, rather than doing
our normal build.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 .gitlab-ci-sage-lab.yml |  2 ++
 .gitlab-ci.yml          | 64 +++++++++++++++++++++++++++++++++++++++++
 doc/build/docker.rst    | 14 +++++++++
 3 files changed, 80 insertions(+)

diff --git a/.gitlab-ci-sage-lab.yml b/.gitlab-ci-sage-lab.yml
index 28737ae161c8..bf219361a20f 100644
--- a/.gitlab-ci-sage-lab.yml
+++ b/.gitlab-ci-sage-lab.yml
@@ -3,6 +3,8 @@
 .sage_lab_template: &sage_lab_dfn
   stage: sage-lab
   rules:
+    - if: $BUILD_CONTAINERS == "1"
+      when: never
     - if: $SAGE_LAB == "1"
       when: always
     - if: $SAGE_LAB != "1"
diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index f325a3e0620c..3f9b24ac8eba 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -6,6 +6,7 @@ variables:
   DEFAULT_FAST_TAG: "fast"
   MIRROR_DOCKER: docker.io
   SAGE_LAB: ""
+  BUILD_CONTAINERS: ""
   PLATFORM: linux/amd64,linux/arm64
 
 default:
@@ -22,6 +23,7 @@ image: ${MIRROR_DOCKER}/trini/u-boot-gitlab-ci-runner:noble-20261110.1-24Nov2026
 
 # We run some tests in different order, to catch some failures quicker.
 stages:
+  - docker container build
   - testsuites
   - test.py
   - sage-lab
@@ -29,6 +31,10 @@ stages:
 
 .buildman_and_testpy_template: &buildman_and_testpy_dfn
   stage: test.py
+  rules:
+    - if: $BUILD_CONTAINERS == "1"
+      when: never
+    - when: always
   retry: 2 # QEMU may be too slow, etc.
   needs: [ "Build allyesconfig, tools-only and envtools" ]
   before_script:
@@ -142,6 +148,10 @@ stages:
 
 build all platforms in a single job:
   stage: world build
+  rules:
+    - if: $BUILD_CONTAINERS == "1"
+      when: never
+    - when: always
   dependencies: []
   needs: [ "sandbox test.py" ]
   tags:
@@ -167,6 +177,10 @@ build all platforms in a single job:
 
 .testsuites:
   stage: testsuites
+  rules:
+    - if: $BUILD_CONTAINERS == "1"
+      when: never
+    - when: always
 
 check for new CONFIG symbols outside Kconfig:
   extends: .testsuites
@@ -628,3 +642,53 @@ coreboot test.py:
 
 # Add sage-lab stage
 include: .gitlab-ci-sage-lab.yml
+
+# Build and publish our docker containers that are referenced normally as our
+# default image
+.buildah_template: &buildah_dfn
+  stage: docker container build
+  needs: []
+  dependencies: []
+  variables:
+    CI_REGISTRY_IMAGE: trini/testing-ci-builds
+    CI_REGISTRY: docker.io
+    CI_DOCKER_LOGIN_USER: trini
+    STORAGE_DRIVER: vfs
+    BUILDAH_FORMAT: docker
+    FQ_IMAGE_NAME: "$CI_REGISTRY_IMAGE:latest"
+  rules:
+    - if: $BUILD_CONTAINERS == "1"
+      when: always
+    - when: never
+  image: quay.io/buildah/stable
+  before_script:
+    - echo "$CI_DOCKER_LOGIN_PASS" | buildah login -u "$CI_DOCKER_LOGIN_USER" --password-stdin $CI_REGISTRY
+
+build amd64 docker container:
+  <<: *buildah_dfn
+  tags:
+    - osuosl-amd64
+  script:
+    - cd tools/docker &&
+      buildah build --platform=linux/amd64 -t $CI_REGISTRY_IMAGE:amd64 . &&
+      buildah push $CI_REGISTRY_IMAGE:amd64
+
+build arm64 docker container:
+  <<: *buildah_dfn
+  tags:
+    - osuosl-arm64
+  script:
+    - cd tools/docker &&
+      buildah build --platform=linux/arm64/v8 -t $CI_REGISTRY_IMAGE:arm64 . &&
+      buildah push $CI_REGISTRY_IMAGE:arm64
+
+create_manifest:
+  <<: *buildah_dfn
+  needs: ["build amd64 docker container", "build arm64 docker container"]
+  tags:
+    - osuosl-amd64
+  script:
+    - buildah manifest create $FQ_IMAGE_NAME
+    - buildah manifest add $FQ_IMAGE_NAME docker://$CI_REGISTRY_IMAGE:amd64
+    - buildah manifest add $FQ_IMAGE_NAME docker://$CI_REGISTRY_IMAGE:arm64
+    - buildah manifest push --all $FQ_IMAGE_NAME
diff --git a/doc/build/docker.rst b/doc/build/docker.rst
index b3bc75eaedc1..397af34e18f7 100644
--- a/doc/build/docker.rst
+++ b/doc/build/docker.rst
@@ -46,3 +46,17 @@ Or to use an existing container
 .. code-block:: bash
 
     sudo docker pull trini/u-boot-gitlab-ci-runner:jammy-20240227-14Mar2024
+
+Under Gitlab
+------------
+
+Gitlab supports building docker containers using `buildah`_ as the tool for
+running the container build. With a Gitlab instances that has runners properly
+configured to support this tool, our images can be built in a CI pipeline. Of
+note, the variable `CI_DOCKER_LOGIN_PASS` must be handled as a Masked and
+Hidden CI/CD variable and is a Personal Access Token (PAT) with Read/Write
+privileges for the registry set in `CI_REGISTRY`. Once this is configured, a CI
+pipeline with `BUILD_CONTAINERS` set to "1" will run the part of the pipeline
+that builds the containers and not run the normal project build.
+
+.. _buildah: https://docs.gitlab.com/ci/docker/buildah_rootless_multi_arch/
-- 
2.43.0

