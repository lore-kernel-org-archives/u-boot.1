Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B0E606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 19:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cw7vznD7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RfZsXkUq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7D8D60AA7;
	Mon, 14 Dec 2026 19:49:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JnH0-rYcOqKX; Mon, 14 Dec 2026 19:49:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69EE260A83
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797277741;
	b=c4qpewKyOhJBViOtV/+cpxSlblxliT6hms7Wlhw4pXARKo6n0c8Q4SU0La1xBTLDgi/4
	 HfLSSFJnwhbqW96lULCBZdxZi6buD2XuwdNfhfmPtv6AsmKaEUGJLRiPPzIFv5zuE7ptA
	 gfuclB07suF2rPZHsnQ4L1sOKOurS1Vixpyyvllj58lBbb9uWwF9ryfsXVRNX6G2y4CES
	 My0eW1BowZOl7nvdTBGXQ8ZgzxQ9C8/2zlb8SMVZOv8A/NugDZZoqJh5A0yAQHWNSYs05
	 WfjKtbGhT98tyDs2E56vCy0++U/Hy5Rzx0Fd/Doev/oiUnsFdwegvp2nygcIlSfZzxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797277741;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xIsqOI76weEgYZOVvPlBwGLDYOQBE0bGdf5SuOY3z0I=;
	b=Ig+YLM4Oq2EOBDoOMcfUDNPSvK0sVVfdByG0cGVP6sZPkYb94FXI8YGZ2iWSQKWLuXhf
	 St1BkpJB3T2EJf1l5Z+1Bnm/Wn1PrN/Z5/Gje32Gu6JsrFbHO2PZJmarbhvrnSfLNoBLm
	 Iz7KSl1TmUW1J27qIv2IjssyLKqVaRHdwCY9KAHzfiv7p+nF0lQtiAxMraWAoeRpkIncO
	 eXgJDen0gmtDXy2PeN5HgYlUaLjk/t6wnyeH4/vvewlINzsXvq5+ED16ASpXVPi2vICgn
	 K3qMBaVXkho3VX/gNvZwqJm91PKLoudKn69r+HhXpmEfkM82S2CG2ru3gFmVKfcPq8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797277741;
	bh=xIsqOI76weEgYZOVvPlBwGLDYOQBE0bGdf5SuOY3z0I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cw7vznD79d7gEVBDv2sz33y1UtPgXnrpfAtMKyeNGuJpZ4/Fbx3bURy6WDP7c5Z/U
	 6UuL9uNPi2bgC8WNGeITT0Pu0Uu6VpoVH7LiiWhpdWDbMuZqu5i3E7QhFHmCQVVp8v
	 ekqr/WNqzFg1KWymUkWNdLF8X1qwCdZRukoLFeCjt2DqNdFAbfq9DazIpsZQCW3Ar8
	 5AfTeQtrq5lfzR8wPZ9PLbGBhpOlgFKWYDGLmwc852Yongsm9sFRuo4wzhM5I31Ktg
	 25HCc1lEVqwxNQTOm5GqubyZ50o6oa4HW+DGdnJwx5Bh9qGqO3KHX2BtCEnPO0DCOA
	 flWzxGgb/GHow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69EE260A83;
	Mon, 14 Dec 2026 19:49:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F13F6D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E25E640515
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LIlBCUGbOY6p for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A92E940533
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RfZsXkUq
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A92E940533
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:48:52 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso2183983f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797277730; x=1797882530;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xIsqOI76weEgYZOVvPlBwGLDYOQBE0bGdf5SuOY3z0I=;
 b=RfZsXkUqkBo0y5Ep1kWN2Sx8eFO7Hkfspn6lMsEAdM5gCSbLnWKb7cbp9bAXlt9eBu
 UxQ4GxoathR+Fy7IW6vxJzFx4Ng5SzVodorPu/Q0bToz/I8c3JzD1ukRYQxx6V2+wyxt
 5JuIrxvzXNuSfXWYXd/SPEVvTxHI/nT41iSFvcO0ICEQjoqExTd0pun0VELWruMcPeM2
 gBHwk8BYeoSgSqD4dqhYhQw1QrD3vHhUM/aB7C8wyYux7JIte2RpZzpRh/jnz1kN6Ozl
 pBf0e06nxaBw8LGOxSkxi26kHoilYm8w2x2NPdhEW9d57lCusAi6RBXzgB7Bw6P1yLkI
 uBLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277730; x=1797882530;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xIsqOI76weEgYZOVvPlBwGLDYOQBE0bGdf5SuOY3z0I=;
 b=liCYLxqdZehI5VDNJFLdNQHl3P8TCk4KYReGBMlvzWjkcuv26FQ1bEK1Ye+f+OENAb
 yCx7YxUiL7CF5RocqIQ5X/YymgedZju6TkJNCQrw1XH9IBfG6bR2kboX2YQAeoM302jl
 xRLroEbnEoDgvt3+224H5fl/gbWu2rlHWNKgbni+HoQZFEic2Iy7iMckxygNw0cp/Jwk
 Ae7HEC1V2LHG8+Mx6fRL40B74e8ihLGp2FCobHyiigvG8Yqjp/UDRijqCOWENkVlSc3X
 qaFEx0BSjkimtcleFTe8q5ehL9mck4MPLt8tSGkyXKw/VAg5Bhi4L2cxvTdWZZIdHY4H
 wqhA==
X-Gm-Message-State: APuU4Z83314ghG6PBj1AUIhT86ZQeql66vwujE9IxZnwM+Ei9kz9wTwY
 8pV+3Vjb6O0YBu9KpihGiQ5yqAgYX6FXtPidy/CCccIwG2PthFCbznLHo/qGFYXPTLN/e5mEFVl
 w27L8
X-Gm-Gg: AZFdTZe8BuvFLSIz3kpj57Nv0h7p6WUrl7Z1lhbv8bQgrn6xdULmm9wSJVLnSmTVGt0
 cgY2FqgPXWON096Dsl2I5uGydJlPqlFs23P+mFU23VEjMoevN71tdUbYWTWaCEVWNe7+vYxIvwA
 RYjYiHXw99YMolSpzYreyL3TKhM2n0+fXMnLm/a9HL3dAoq6KrTgouf2WYGFDXJgx4ebdWarIyo
 L+8aeL7TYWc5EIH7Fyv2KJ+XFJ6T/lr+mh0ksGsmp0DKXdpn+SOkagP3dQ96FHcMRmnyRQbbzzv
 cAED4TH0HZCCgNlqrEq04khFYJ0LwVlioQ3o0lJHS4StakEV4cDLL51PETXNk2q19Kc9t41INbl
 NLJjrUhuZDwaTRGLfLTuCfqhwISNe6IpAqU+7zpw9raUxUmolFU1jhZGk0+nXh0Kq0ky5IdkvLf
 SvXWS8//aA+U72ab//3CQwTEw7+i2thUcko4MOPAXxVN9upTMRowUO24g6Hj/ISwWUSusnRUO4p
 7xAo+VE468WNlxvkEP5gaD9SWTYZsYEp/RB/sJzCKrWg/GsHNfVdWudVxaP5PLPs1dEo6Kbvvp8
 hEV9+qK3qMTRipI3Y/Vf3RdamvEHRyOcp/dkym+0ax3GoyHlOXEe1sXDY6MCOZqb83M384G3
X-Received: by 2002:a05:600c:3b94:b0:4bd:c5d:7dc1 with SMTP id
 5b1f17b1804b1-4bd0c5d7f4amr111492975e9.14.1797277730479; 
 Mon, 14 Dec 2026 11:48:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90382677fsm39929f8f.14.2026.12.14.11.48.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:48:50 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 14 Dec 2026 20:48:41 +0100
Subject: [PATCH v2 6/7] tools: update stale references to patman
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-remove-patman-v2-6-6b57f86e3c0f@baylibre.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
In-Reply-To: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Johan Jonker <jbx6244@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797277722; l=6273;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=pHQLB4km5scr2H9Jg2677Cqjy3rYv8jz7+VEGEzJdzk=;
 b=FfYZpl5G7kHFESpFOB3ibbBH1UWCmtgQl+KkFqCZPb5hVedYfZkDD47OhoWXUO928JAyyhhvw
 gymcgmGzRpIBVOBvHQVLmX2JgmNfMPG1pv6hkZDtcl1yWFeBTuWQYb+
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

Some comments, the binman install instructions and the style.py
examples still point at tools/patman for code that lives elsewhere
now. Fix them and drop patman from python_cq.rst.

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 doc/develop/python_cq.rst     |  1 -
 scripts/style.py              | 12 ++++++------
 tools/binman/binman.rst       |  8 ++++----
 tools/binman/fip_util.py      |  4 ++--
 tools/binman/fip_util_test.py |  4 ++--
 tools/binman/main.py          |  4 ++--
 tools/buildman/main.py        |  2 +-
 tools/dtoc/main.py            |  2 +-
 tools/dtoc/test_fdt.py        |  2 +-
 9 files changed, 19 insertions(+), 20 deletions(-)

diff --git a/doc/develop/python_cq.rst b/doc/develop/python_cq.rst
index 1e209ff197d6..52ba14459aa3 100644
--- a/doc/develop/python_cq.rst
+++ b/doc/develop/python_cq.rst
@@ -7,7 +7,6 @@ U-Boot has about 60k lines of Python code, mainly in the following areas:
 
 - tests
 - pytest hooks
-- patman patch submission tool
 - buildman build / analysis tool
 - dtoc devicetree-to-C tool
 - binman firmware packaging tool
diff --git a/scripts/style.py b/scripts/style.py
index 7b73b007dea8..e7ab07faf53e 100755
--- a/scripts/style.py
+++ b/scripts/style.py
@@ -44,13 +44,13 @@ def get_module_name(fname):
     """Convert a filename to a module name
 
     Args:
-        fname (str): Filename to convert, e.g. 'tools/patman/command.py'
+        fname (str): Filename to convert, e.g. 'tools/buildman/control.py'
 
     Returns:
         tuple:
-            str: Full module name, e.g. 'patman.command'
-            str: Leaf module name, e.g. 'command'
-            str: Program name, e.g. 'patman'
+            str: Full module name, e.g. 'buildman.control'
+            str: Leaf module name, e.g. 'control'
+            str: Program name, e.g. 'buildman'
     """
     parts = os.path.splitext(fname)[0].split('/')[1:]
     module_name = '.'.join(parts)
@@ -68,8 +68,8 @@ def process_caller(data, conv, module_name, leaf):
             key: Current name in camel case, e.g. 'DoIt'
             value: New name in snake case, e.g. 'do_it'
         module_name: Name of module as referenced by the file, e.g.
-            'patman.command'
-        leaf: Leaf module name, e.g. 'command'
+            'buildman.control'
+        leaf: Leaf module name, e.g. 'control'
 
     Returns:
         str: New file contents, or None if it was not modified
diff --git a/tools/binman/binman.rst b/tools/binman/binman.rst
index 3a860421a697..69843cdc5eec 100644
--- a/tools/binman/binman.rst
+++ b/tools/binman/binman.rst
@@ -382,11 +382,11 @@ install into your `~/.local` Python directory, use:
 
 .. code-block:: bash
 
-    pip install tools/patman tools/dtoc tools/binman
+    pip install tools/u_boot_pylib tools/dtoc tools/binman
 
-Note that binman makes use of libraries from patman and dtoc, which is why these
-need to be installed. Also you need `libfdt` and `pylibfdt` which can be
-installed like this:
+Note that binman makes use of libraries from u_boot_pylib and dtoc, which is
+why these need to be installed. Also you need `libfdt` and `pylibfdt` which can
+be installed like this:
 
 .. code-block:: bash
 
diff --git a/tools/binman/fip_util.py b/tools/binman/fip_util.py
index 9d2eec82a0aa..7d2ff180830c 100755
--- a/tools/binman/fip_util.py
+++ b/tools/binman/fip_util.py
@@ -32,8 +32,8 @@ from uuid import UUID
 OUR_FILE = os.path.realpath(__file__)
 OUR_PATH = os.path.dirname(OUR_FILE)
 
-# Bring in the patman and dtoc libraries (but don't override the first path
-# in PYTHONPATH)
+# Bring in the u_boot_pylib and dtoc libraries (but don't override the first
+# path in PYTHONPATH)
 sys.path.insert(2, os.path.join(OUR_PATH, '..'))
 
 # pylint: disable=C0413
diff --git a/tools/binman/fip_util_test.py b/tools/binman/fip_util_test.py
index cb4001be020d..59c9c4888e53 100755
--- a/tools/binman/fip_util_test.py
+++ b/tools/binman/fip_util_test.py
@@ -14,8 +14,8 @@ import sys
 import tempfile
 import unittest
 
-# Bring in the patman and dtoc libraries (but don't override the first path
-# in PYTHONPATH)
+# Bring in the u_boot_pylib and dtoc libraries (but don't override the first
+# path in PYTHONPATH)
 OUR_PATH = os.path.dirname(os.path.realpath(__file__))
 sys.path.insert(2, os.path.join(OUR_PATH, '..'))
 
diff --git a/tools/binman/main.py b/tools/binman/main.py
index a0c775fd629e..380419b25bd3 100755
--- a/tools/binman/main.py
+++ b/tools/binman/main.py
@@ -29,8 +29,8 @@ srctree = os.environ.get('srctree', our2_path)
 #
 sys.pycache_prefix = os.path.relpath(our_path, srctree)
 
-# Bring in the patman and dtoc libraries (but don't override the first path
-# in PYTHONPATH)
+# Bring in the u_boot_pylib and dtoc libraries (but don't override the first
+# path in PYTHONPATH)
 sys.path.insert(2, our1_path)
 
 from binman import bintool
diff --git a/tools/buildman/main.py b/tools/buildman/main.py
index 77b9bebed276..16b812391e20 100755
--- a/tools/buildman/main.py
+++ b/tools/buildman/main.py
@@ -14,7 +14,7 @@ except ImportError:
 import os
 import sys
 
-# Bring in the patman libraries
+# Bring in the u_boot_pylib libraries
 # pylint: disable=C0413
 our_path = os.path.dirname(os.path.realpath(__file__))
 sys.path.insert(1, os.path.join(our_path, '..'))
diff --git a/tools/dtoc/main.py b/tools/dtoc/main.py
index 59b98b0fa9f8..eec884d63365 100755
--- a/tools/dtoc/main.py
+++ b/tools/dtoc/main.py
@@ -26,7 +26,7 @@ import os
 import pathlib
 import sys
 
-# Bring in the patman libraries
+# Bring in the u_boot_pylib libraries
 our_path = os.path.dirname(os.path.realpath(__file__))
 sys.path.append(os.path.join(our_path, '..'))
 
diff --git a/tools/dtoc/test_fdt.py b/tools/dtoc/test_fdt.py
index 66d346b1272d..7227ad30750f 100755
--- a/tools/dtoc/test_fdt.py
+++ b/tools/dtoc/test_fdt.py
@@ -15,7 +15,7 @@ import sys
 import tempfile
 import unittest
 
-# Bring in the patman libraries
+# Bring in the u_boot_pylib libraries
 our_path = os.path.dirname(os.path.realpath(__file__))
 sys.path.insert(1, os.path.join(our_path, '..'))
 

-- 
2.34.1

