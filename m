Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E204606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e/ERvNvr;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GXziBZ0U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D79088220E;
	Thu, 17 Dec 2026 13:31:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5sXAN4U1U1uT; Thu, 17 Dec 2026 13:31:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB21F82206
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514278;
	b=QYF3wjH/QaX3r7gBNGciOk6TLqX2d+RDHRKjMjAwOvrNdkogn5tg7i0ZG6cToXB2pjO5
	 YuQc+T3TH313lx5AhpnGG3dVg2tblwX3d6KJ52o4Xn87qwFh9xQDP6md+xsP/a1tAZUDm
	 4HEHhpVMujjRgQ5hZDaaTVYtpEgxuEOVKPkehvLjZE2ooHgILwuR93qjE3KpwFiW1nwPq
	 7xObc0pKIAjoWXP37gKGnzsyjDqJp5xKI3fnfGkgcwY3ObjbmV+0XJD19wZs96ixmSrDE
	 fBd3pEOMIjj3tWqCnH1ix/SlSC03iZaF8ct/R8J/CJb/kHCFmaLQtqwWnMxgaf17XCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1RwowBaKoGNis5CAJ2yB+wfjmDdetK8klVKxpO9f254=;
	b=g0XZGsxV8SW1V3DX6VWS1dBlXPRDo3A7/+nP8m1veS4KirP2scOXW5Qh+hpkYYCbTqvt
	 uiDCn1X/+KEDl6HqA8qvxjHxWC4H/j3C/X7mdRqGljOYYGMhbMgpeRFBpCKrdKVNxPZ/8
	 TajG5DmWnXA3DfPCi38KHbmxe2GZVff7Jw8oncNomF9uejTEcImT5jj+brYqsbR5Q7sr7
	 QscZhhDuL7vMbuHyAILb2dQaPUaXs7Td1YqLZhpbFEQTm1S1+8Zjx40pZejDw8B7ujaoc
	 ECkQDWGPbkam3xVQPaYyhx+XvduNFblGVtdZteurSxsbVnGL7ZPByE8czMR6+7rt4rQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514278;
	bh=1RwowBaKoGNis5CAJ2yB+wfjmDdetK8klVKxpO9f254=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e/ERvNvrd3m6ekU4ffg/nRhahak7bHaEuROP7WvoeeFqByUynUxxDjP0VNKv4oMBL
	 uesrIB20HSPiyTYuE4KVxFnEPhA6Y1YnFp7GCu8F3SD1eFVjRmQnPYOyFaBrmK2KYO
	 YhMKeqQbGEaSxlRaYPU9M61BHhYLcJlSJn8iPQRSQtfQxxZfW8SSV933A3cCI0Vu1h
	 e8qglHO7W43gAsZLWMRjNLuMeiXCYwlPz5J7Cu99PRhYqBeggsfrT8G9UWQaUe9Sgd
	 sIukt7PAeIPejC4weePFGhMKZsQRGIuJDdP2N0Y6tB1oFgbq/1JYknXEesMwwKwSnY
	 vGQbUaSoOraeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB21F82206;
	Thu, 17 Dec 2026 13:31:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C8288D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BA42260F02
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjG21DyCSzSG for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C2B660EFA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=GXziBZ0U
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9C2B660EFA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6aa77d4d968so101925a12.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503833; x=1798108633;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1RwowBaKoGNis5CAJ2yB+wfjmDdetK8klVKxpO9f254=;
 b=GXziBZ0Ulzy3jog1bws3ln7h9emwzV+40UVJ4VhtHvKagKgJf3XPPSTw+L7A0QLRMV
 GPw9fSO69yP8GJjn56k+zHHWF3u8BK7bpgkVP+SVCcwVq9/O6hu4pnGW8yN2q5Q5pSCj
 Smkkd1l+gHKZY5kDRLkQQ4lyhj/WqgGzC9mp218IHciMhoaVdeL1gRJzd9fv8/FF9YaE
 Mb1j01ZOUZutcmXmd7FEk0/Mu+718DGh2eHib4zeK/cP+yjGSQQBeQrsrWkWLs17l3uO
 Tiyyovnphkj5Ca4fCLgb6aKe0e8FOOVUkgwLkYPyFDGs+uL5C2kp4cl2cPKO0bZYO5Ub
 SKMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503833; x=1798108633;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1RwowBaKoGNis5CAJ2yB+wfjmDdetK8klVKxpO9f254=;
 b=XKT9+P2pvqk/AX7KBOWTTRYJoZALdwoSKSPxuhPqSibAVvBUIYu4fpx3orVHdkAp40
 FwtsC+b5ZLPuUAgxqMvRbJdDpPQgTlMK6b3P0N6BcCp2po998N7ZiUMfgPUviyeogGlE
 +ek5FmGurKPE+V59Dvg59gNGWjYfvyo5YoUaouqmYbSFCtEZBrfoQ/pj1K40T6kB6+/l
 x6R26iIIstgxEHJb9PCJYUJuvnxehea7PGJgJ/IIEB5gOiUyiYFWndwp1Xi3frCX/hTb
 CeaeEhDsOyfsFS4c7N2CeUAK8EALNcYpIG4NSpBt7nm1GIXp0b5tbeiBEzRnbKjB4XF/
 x1nQ==
X-Gm-Message-State: AB4q+uGPRtvZATD2TuodkLW8s5iolYf22YRx71TJPxVGjbGv06T7qJU/
 uQ5H7jbgu2kBiJr3ON5dm4oxCpt9tll+2A4EzEv0zaXUFnX0S6lKP2fzNgWaYTwoXILnLCR0QJP
 6X+iT
X-Gm-Gg: AZFdTZe00BinX3WZfQ/1DbpSNXvL+v7nfrekiMqpdx2qq58YsFSLFVHQ/FCJvZOKPdz
 j6vS5q1ZMy0X/GUjNR4eQ2gIA/A7Jo7/eNG0/XES8G7IPz/0IYpcraxmyREmFwbxwi+GXRVnKgf
 Tr4iJ36T7bVYm3n9HoyCJawecrvnj2/QYwztWs49hqWoVat9oKf/dBh3T7lXU1WsDgJ8FBmQfzx
 V+WX6pZ+TK0K0a1HoGcd2nXloI9GON9lTVWlCu7pZs00wNGA5VutOUt2qVDM28UlrHLTuhNTgDq
 3AdBm4eiUZzs58yIgRrE0AUKzFCoTopdAa7TOp4Hs41tea0lL8voDrsjeXno5o/VvyGK27wmzUf
 KaZqVGRXs8uePSKqQmgGj6tbSqtzwc2ZoUxp+iIcTmj9CRPe0zei5WBeH34gTKMK3vEi4B5q24+
 J4C23hcjfRdgr+GRchctTULNC9SEl2WPLO6VI7ux13T+BTa9qp/SUeErDvVqu0HL1S2HXfBtX2t
 NQV8k+EW7CIOFwwF09Qe/zgXSenORsf7eXuPPpgoXgS2NDtBBwZWLpEmNa+ad6Z2/U1Uyz4fAdJ
 EYz8JbfBz9+KzL1Ikx0tbTl/cRgwLmPM4eBBeAqf+xqGEAXLIwj8JinVyy/fer9fSzKMnMTUZt1
 986ESUPO1xBc=
X-Received: by 2002:a05:6402:c709:10b0:6c9:26ef:ff1a with SMTP id
 4fb4d7f45d1cf-6cb350a2477mr893317a12.3.1797503833038; 
 Thu, 17 Dec 2026 02:37:13 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064da863sm2684431a12.35.2026.12.17.02.37.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:12 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 03/16] tools: update-subtree.sh: add tf-psa-crypto and
 mbedtls-framework
Date: Thu, 17 Dec 2026 11:36:40 +0100
Message-ID: <20261217103653.2814395-4-anders.roxell@linaro.org>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mbed TLS 4.x keeps the crypto code in TF-PSA-Crypto, and the scripts
that make the generated files in mbedtls-framework. Both are git
submodules in the Mbed TLS tree, and git subtree does not follow
submodules. So U-Boot needs them as two more subtrees.

Add them to the script. It also always fetched the master branch, but
TF-PSA-Crypto and mbedtls-framework have no master. Set the branch for
each subtree.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 tools/update-subtree.sh | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/tools/update-subtree.sh b/tools/update-subtree.sh
index 536b3318573d..c4ec1f39236f 100755
--- a/tools/update-subtree.sh
+++ b/tools/update-subtree.sh
@@ -17,7 +17,7 @@ set -e
 print_usage() {
     echo "usage: $0 <op> <subtree-name> <ref>"
     echo "  <op>           pull or pick"
-    echo "  <subtree-name> mbedtls or dts or lwip"
+    echo "  <subtree-name> mbedtls, tf-psa-crypto, mbedtls-framework, dts or lwip"
     echo "  <ref>          release tag [pull] or commit id [pick]"
 }
 
@@ -36,16 +36,31 @@ set_params() {
             path=lib/mbedtls/external/mbedtls
             repo_url=https://github.com/Mbed-TLS/mbedtls.git
             remote_name="mbedtls_upstream"
+            branch=master
+            ;;
+        tf-psa-crypto)
+            path=lib/mbedtls/external/tf-psa-crypto
+            repo_url=https://github.com/Mbed-TLS/TF-PSA-Crypto.git
+            remote_name="tf_psa_crypto_upstream"
+            branch=development
+            ;;
+        mbedtls-framework)
+            path=lib/mbedtls/external/framework
+            repo_url=https://github.com/Mbed-TLS/mbedtls-framework.git
+            remote_name="mbedtls_framework_upstream"
+            branch=main
             ;;
         dts)
             path=dts/upstream
             repo_url=https://git.kernel.org/pub/scm/linux/kernel/git/devicetree/devicetree-rebasing.git
             remote_name="devicetree-rebasing"
+            branch=master
             ;;
         lwip)
             path=lib/lwip/lwip
             repo_url=https://git.savannah.gnu.org/git/lwip.git
             remote_name="lwip_upstream"
+            branch=master
             ;;
         *)
             echo "Invalid subtree name: $subtree_name"
@@ -70,7 +85,7 @@ remote_add_and_fetch() {
         echo "        $repo_url"
         git remote add $remote_name $repo_url
     fi
-    git fetch $remote_name master
+    git fetch $remote_name $branch
 }
 
 if [ "$op" = "pull" ]; then
-- 
2.53.0

