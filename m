Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA30606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HWDlN3zS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dRBo96g2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4898681F55;
	Thu, 10 Dec 2026 13:40:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mvGEAyfnfhK1; Thu, 10 Dec 2026 13:40:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF4B881F79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796910038;
	b=ni64vgbyLjbAsvcBSyysl46dwPwo3UwAg8rrlbvOtl1LNRo/uEbDsOUZnqGQC8u3vLjc
	 BpmhSsXs6cXmcYAdEyNsj1YOIHRUC9AspN3qKs6azZPU/PRNeAUbIGMIpqZ6Saf64tPKd
	 H8uuIZSP4l2xsEwra12FYKbvxUQSsOPmWjLxuO0bLBb5MuKPNLJAdBT1kzuc/Rhlcm6mk
	 8xYD86etC1gOM1HwE+LjCZQnyqwxoBbQcCpWqS3A9KbNSL+wRhPrskBQURtl3CDOTuxdQ
	 HJy7bgaZ7uCOGo7ZMSD1aZer5Z5fYSf0Z1pRqAL6owYArUNHoK51eKOCKfH7MERiNuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796910038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nk/F1U2G+JusJo5Ad2/R+QC5u0Omt9XWwuSykA7Gb4Y=;
	b=oKkdIJIMtlSmHG3zwQLuW1oEHk0uiwVdQ80CNd07ieleOA2R2jPWFANh9nQFCHqWdx3A
	 SQnUjSqKu21hwFD1vdktNUmNatQTjcWF8LB1tLv1BerD1Bpy9Rj+98MhfZzuUBjc3LPzi
	 vePOY/V+JedimOOluCdAx22njQ8eCrgW7Kd4oRds9Ah+m7xc9jg51TxrHXobAatGxudnS
	 /WI4neMgzC9/MMU0zOP+OqwdGLPEbsHHvdkvwAiCEWOY4qJMwORcsvo9JOAjXwCbRki6t
	 Um2edmsuiSK0bUL0gyG8beSG/Vdbjttvp/ZmsK1+jYEVbf648pmWr1nJ80WMPCoqT1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796910038;
	bh=nk/F1U2G+JusJo5Ad2/R+QC5u0Omt9XWwuSykA7Gb4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HWDlN3zSOMbIiC6yTt/6YNHuoYbtS6+sk3/NXzh5FqWrb2LZD3Nfvap80QOwvHcGO
	 0V+C5QY2fVrfofpTH9qF9PLD4eSib/z9pTowtW4uLWdkYw1t2uTUfGKUeiMhHBSzYG
	 9B9O4Lg4FThEG0IB+jsLrHuyQAUqoOateL+qHP3A93PS/fWr08qjLnhnkkx7qd6ZSD
	 13ISMIeVtrnhEZio31RD8btS1tkC9LMLWCaosKVh7GFwXJg95TqBP0vmB18la/4n2M
	 rYLzWv40yLB1ux8S1/XWGoSwfBvBJEh9KkCS9Wzd7/wEGB3NEISkvALixswkeJCcV0
	 8mPt5WI86E4ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF4B881F79;
	Thu, 10 Dec 2026 13:40:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 84E8D478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 754C6400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P4Z0YUuC1DAI for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5A86940071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dRBo96g2
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5A86940071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:30 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso8616115e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796910029; x=1797514829;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nk/F1U2G+JusJo5Ad2/R+QC5u0Omt9XWwuSykA7Gb4Y=;
 b=dRBo96g2pElTtMUFjMfQBA96/RIjWde4uvjDdNUKIr/3VpYvPGFcuurdlg4Ehdabrl
 iIsN7Zv2en/jifE8R+bJqhTmJCxqmq6mRYr3Rj2QFlGCuMnmTqA8WnUbmMnbJV9dTkdP
 ErqmSz9/A6O3kgodJzBAxoXEcFgp8YJQyu0BdjXeER+IQjBOPlmEVRiN5kyXnjkpscgN
 /C8fWa3JVlL/w6H+Cyn3DIJP0x9vZQ/8M+HyrIy3D+Ib1Uv5VlFVNbprmEdx6cgGrsr0
 w4OpYfuwfvfxNNv3APq3liwpl7AKtfpMyPtqasw7qJgD2eym80EBx2ygB9HhjlD5/JUt
 VqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796910029; x=1797514829;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nk/F1U2G+JusJo5Ad2/R+QC5u0Omt9XWwuSykA7Gb4Y=;
 b=giNBhfwpdRbX61A8KgiNkTun8JF0sQoBw1TE1PxZyVxBXdjfdFufz7Gsu6nTg705z4
 JpcN5dQrdi7m+OCM/39YV8YSvabds2hvipLJE8h0ZCcY11WT33L4R9ZXT8qmvznLGwHi
 Q6TGPecqRUuAgz1hwgFqHuc96yMPZFzIr0QhwSiUJp7QvRPhQhU9TLczoFEX2vkva6vA
 Fpg65X6uK7uGfKRg1ecIvf49V+kXF8UX3AnCyONV3LnqEnODezD7t3IEFjYSaK6YntZc
 2UJRTXWk+o+tVTAhPFbRGUgJHcYtJx/hgfVCd/Ni80sS+7MKPkhy0J72nNrwf1r0hqX7
 tFJw==
X-Gm-Message-State: APuU4Z+DEe/s3uR3ACPi/s8ZP/IuNhecuFXGuJtaAv6g6/nBuXGgA+Lo
 DDH1iklT0LhzRJ8m5Mxt+2yrl+4p1nquMaoHhNXfNjaXcxEZXWFQoBHDm4jpJj/VkWQ=
X-Gm-Gg: AZFdTZfa4OZdC0Iclt7Smwhmyaf+ZMwbcPc8fdbuk1BOoKPNY6AnKAM9IvNyFdi/vZv
 tzXEaUK3TmYThYekmYa15yPhkJf2yc2qsEGWD1VBMYKwxhVioHqRSdYfBTZeRXqIoLUaHKGJQNe
 29nyN1iPJqSWP2qoPh7hucWaQvy+Znyx2T4bKXFgz+Bkv1zFSus5lT1sOoalYwVNss77qOhhJyM
 2U93FNOIA0K6eo/jW0I59emucdWExTWzqyzCLXJfCmJP6nuH2PuSBSyVktjeM4Xztp8ZizbIp9D
 J7MSRkPJJWl9o3pvm/ATisv/zSQrsyYrTF0HEpsrHoQoXlRSTMsklxhrSeqUfk0otHEbaewQBj5
 qdcMy8o8vpE/fmh9meYugOXN/iLV+H/9+4TDFaEx9dcwdBnylneZNGJfTQz5ZYqA3qUIIhq+vDc
 l3ne1U3e2DKYxGHkPUvTaGfBOrEWPWUtvU8hTyC/K63MU7LYcD6+T62CoDF9H9yhGtWoStQgdtD
 JgiU6TNaZBqgLAuxKt4enCh+uDGiR3hzZG1l/Dh1LSbt0Nx2XJkJlotK2F4xwGr5IQwdr2EgUXB
 rlqjN/cfcxCygFJ2eaoD0Z+k0zX7MJwmy9cIdn0197JC0f/zoD4G17DauczprE61+K3DoBbK
X-Received: by 2002:a05:600c:8693:b0:4bb:7ad9:311d with SMTP id
 5b1f17b1804b1-4bc19dc1e39mr35931225e9.19.1796910028822; 
 Thu, 10 Dec 2026 05:40:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm13409243f8f.37.2026.12.10.05.40.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:40:28 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 10 Dec 2026 14:40:03 +0100
Subject: [PATCH 3/4] tools: update stale references to patman
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-remove-patman-v1-3-d1be3b14b16d@baylibre.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
In-Reply-To: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910025; l=6217;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4qdz02lJkGVvcQo7iTMxO3UFEK2LzoVExZGtLxdE7s4=;
 b=RX0nBXokDpzsypOtrmDzcuUPAt8MzjWTTSjnTv5KOf5Cj/+q5THoNldTm+9tf16yDw9C2vg6d
 KOuW6JSHaqNAai/5KzYpzkDaYquNrN8obVInW/XomR6a/NfUt/YYHbe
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

