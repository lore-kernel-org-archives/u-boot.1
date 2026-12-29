Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C5D606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AEVlnySr;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=m0PFIPNO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43E0680D4F;
	Tue, 29 Dec 2026 14:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdtx9nVZTZsp; Tue, 29 Dec 2026 14:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 139B880CBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554305;
	b=ZUuz3QiGBhtNxU45cj4uGCVAWMuzXREEYEF7Zdyz7kqACnq1sufMnMV7sGEyWjpE3HKr
	 HNWFGAj43cDDlAVX2obWvv5p57QGJACoPigZoJ4weyb/aosS57m+fjOUGlpbFCzwx8YnW
	 zlqckjooIzNL+FICIwun2WR8p7pKAHqr/mfZ7/bbJievYf1S3uFpUdUa1jsEl7mCHAHHU
	 4cLxuhNKyEE/6adjSz2YSE1WQTLkcJ4VZsN7yPHE3Gp0m2iF9FKv9p5EmgFTcijK0QTfq
	 Su44N/uwVj1b0Vl+l4XQsXqaUhO4Sf7pqiWgG3i2iRafeXObm2DlitU95uhIRje19IA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TGKdEXS4YR+z2OwWB/h15Nhybpa0LVxsAhWEfl2fRl8=;
	b=lseZAO2cfk/I9fT5rT/+IPRrbUCmFnEhP54VKBoMvZVoVEc0uT0y8XAeLWdLe0MYz0K2
	 j8ejfs8Dj+A+3A3CrpIaXzxVxv23Dg9ObSFngpbe4F5mGT0YuEccoRRA4epn9IquJpSvb
	 a8sBP05SUVlgki6e6rdxu3OwNZOQAwvX/+VXmg58qG27J6tGyC8niW9eWqAZfA7C4i1iK
	 xXZDkJ5SIZAZU7B93rsO/7uPLVaHTrXK8FUR3eXyI1GUiWt+At04YJ9GlcNPn543IK5tO
	 X0uhf4vSH3y/Qfu7gZaMduGFpycB4MpKAAVo576LF3DCMw+H7pYOI3LrWLr896iebAQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554305;
	bh=TGKdEXS4YR+z2OwWB/h15Nhybpa0LVxsAhWEfl2fRl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AEVlnySr0a8HxGWPFwmOwCRypIpZr8QKzyb4Gxf8lhJkBx0QVdqYQg89hs5UOzkHz
	 22D7G9bdebTg6g8EkxFc8r0uU6EPjKRuVT1WRtNm00ffqlpbj/MZyzPRGOWGr9BCQD
	 Hul+cmgnQo0CSg75YZPV4nd3pPrqPD0EOekSmLjzUxWZbEa1J85NcZfL63uQaXpokm
	 5tRTE3Pze5UyQ4KazRF72RXvuNfj0aHFCXpdlmdGTJ/PsPVihhgCM6hEiN47jIT2dy
	 OOF9JkSKF/XuXg4V+4BHbuhplsxnmh9wO6WqBfBiAgfHCqmPLdIlicN01cESYh+3Ed
	 WzKt/bbWRD1OA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 139B880CBC;
	Tue, 29 Dec 2026 14:25:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F4D43D9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E961D400A2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9bmNA97230AL for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 03:11:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 25CE440087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=m0PFIPNO
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25CE440087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:15 +0000 (UTC)
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6730E3FC53
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798513874;
 bh=TGKdEXS4YR+z2OwWB/h15Nhybpa0LVxsAhWEfl2fRl8=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=m0PFIPNOzDQ15r/JKzFu/P1DVE059jftsgwBpS0djFaAYwugXcCLZNMUWfVKYP4Ys
 eqxXP/pl5GzQ4KsNXMo3i6Rds22QeBqtlCq0hqN1OL41QfdDdRLny/Ig9vPBmFVoRU
 CT6MHFxTN6CcGmbX2vkyhF5WEyKN9/Sw7JUWwDhFUhg0bYIxG2njJMKa9HILiNnCMT
 2aX+StDFuoUcwzP7pJ4E+vkUEB+zIy/JWMKJa9rHexckqKjBI08GF6GfNs/GFlHs6T
 5HFOW9YXEfO/n/iDZ0k/8dcBuNO5nl7P7N+uCMEh/1xzzNUOECXDMMwiUMhp/R18i/
 yigtA8XBeKR47fEcsn3oiia8kTze6Znu6F4w8UTnI/Jc7vOppzeh3kzAK0fMRQhMoT
 zqIQAYcAACh0UFeeLBGWYo1R8Pf3IEsodQhoshEC72La+AbFYOrBRUj7jdjaKpZVNU
 7Ht/JpNDyEQbt4ACqwhABQ7DHtBvgqAutUei+DS0wNqq5E7nv00S/o7zgmKqaQPd5a
 ItQsXSfW3Pj6/GHS6OzyYisYgY+3PIDFgTq5Pap8c443m63rz9XA0GP3Kiu2FrI8mI
 k93aiLNUpSF7HBbq+cP4Tuw1D8OoKp+OxIGLzoz9itCQnCcCrxxXsdDBVl+G7REihl
 1DKaZWYtva09VZHa/6R5lsqE=
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e2c860dbd2so4061505b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:11:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798513873; x=1799118673;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TGKdEXS4YR+z2OwWB/h15Nhybpa0LVxsAhWEfl2fRl8=;
 b=FhZc6+6Cyr9MNaC95bRD1nkPRILd5CygxXHzszHQkaIegKGmuNflXOpLUPKP5uDtR+
 7jdq7AAkxZJ5IjPvVn48PLjIqOt6Y1jWMvUSBFFb0Jt6JW+xyFgDsJFtkaaZNQeP86an
 lVcwqUKG6UsL5cEKAN8DJaX/YUsLd/lmQc+6jTSCugUSIzjYpgKXR4wZDW9a5sW3ZeSW
 12Gvc193vyM0wu2Do6FuYaQTsR7f2LNZGkMB+HrDK5TGCRE7c9KCrfguI4sPbl3jkrGT
 rJ9GCF5nlFXouIYnzU0k6RcVHJALFaARD/aIzyjogjsbwsS9oxame/YSM6WP8OZAAQa7
 02AA==
X-Gm-Message-State: AB4q+uEG3ZpOpOtomt7jXI7zC1/4B5gLgJMM0tZ52wpGTNcdvzPNYsdl
 OjKePoliXpSyncdCr4VqjRF71AbmCFUP719Tw9cCIvEMGlE7CfrV+ZKKaw7xS0G1yxfv6yUyHQM
 AqyJ9t7vin99ZOrrYUa7T+Z+eimXI1KSGlO7252typ2vYympl4Nbz5/aEsn2mIPHXfjyRuHeUcD
 H3ykZfT4WpUQhBBhENOg==
X-Gm-Gg: AZFdTZeqvafOhS6YEuZ7m2By0/nLO7AN85QGeUQrLwc+urjnpYDBIzCF0MwLr9v24KI
 tWPaQb8LvhzYByLC9TFZmdF7GVd60Z/REdjOongOEtEdpCnTAvaFBSXxn5gGo1VHvpbBvMadtlS
 88q6Bohpb3YB/a54tt9fA7wLAejGupq2yChcZBE7SjxlR3vKc296yWLD4NaMu91/xwteWWgjFKW
 XNQ7H2pmUmxnz5TF4ey6t4tNJ08xOPXyB6YFKXVQntwwHeHxbz0/WUoCFQ8l475AldKLDGMb5+/
 8FGLKGJ9Y0cKazhk5WPp4kFyo/iys3v9Z/r0sXq7BXgnhnXfaq/fevXFmxbfBYuawbUPNd55p2C
 5pSMjSKue82075mT8V6DEOEpAoecvc084caYGY0HLfL3Hvw1USlbNtZVQHxI2BCHY/ODnfpsRXB
 d2wUEq/8lKn9bdL/u7xpH4gaNLD5pKysVdqMXqLWbW/rwByqROe1lvoD/fK2MT+Ie40zamA+2kQ
 HvcFONJDdpcMHDlbJA=
X-Received: by 2002:a05:6a00:4b50:b0:8a0:6417:8f9b with SMTP id
 d2e1a72fcca58-8f26fc385e7mr14492560b3a.32.1798513872750; 
 Mon, 28 Dec 2026 19:11:12 -0800 (PST)
X-Received: by 2002:a05:6a00:4b50:b0:8a0:6417:8f9b with SMTP id
 d2e1a72fcca58-8f26fc385e7mr14492548b3a.32.1798513872344; 
 Mon, 28 Dec 2026 19:11:12 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d269-8bb1-43bc-a815-a9eb.dynamic-ip6.hinet.net.
 [2001:b011:3808:d269:8bb1:43bc:a815:a9eb])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm20938754b3a.48.2026.12.28.19.11.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 19:11:11 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Rasmus Villemoes <ravi@prevas.dk>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 4/4] test: py: check the space mkimage makes for FIT
 signatures
Date: Tue, 29 Dec 2026 03:07:51 +0000
Message-ID: <20261229030840.1382131-5-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229030840.1382131-1-aristo.chen@canonical.com>
References: <20261229030840.1382131-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkimage estimates the space that the signatures take in a FIT and the
public keys in the blob which receives them (-K, the key blob), and
has to cope when the estimate is too small. Add tests which sign such
FITs with an RSA-4096 key and verify their first and last
configuration with fit_check_sign:

- 80 signature nodes of about 1.5 KiB each, and 20 of about 60 KiB
  each, where the 20 take more than the 1 MiB of room that mkimage
  adds at first
- one signature, with and without free space in the key blob. The
  public key takes more space there than the estimate, and the FIT
  must be the same in both runs.
- eight signature nodes which a comment makes larger than the
  estimate. The comment is only stored in the FIT, so the key blob
  must be the same with and without it.

For each FIT, check that mkimage gave back the room that it worked
with: the FIT has at most the estimate as free space, and the free
space of the key blob has grown by at most that much.

Also check that the key blob is left as it was when mkimage cannot
read the private key and when the file of the blob is shorter than its
header says.

The tests do not count the signing operations. They check what a
second attempt left behind before: a larger FIT and a larger key blob.

Without the previous commit, mkimage fails on the 80 signature nodes
with "Can't add hashes to FIT blob: -28", makes the FIT of the second
test 1 KiB larger when the key blob has no free space, extends the key
blob of the third test to 51954 bytes instead of 8434, and extends the
key blob when it cannot read the private key.

fit_check_sign also succeeds when the key blob holds no key, so check
its output for the key that it used.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 test/py/tests/test_fit_sign_space.py | 223 +++++++++++++++++++++++++++
 1 file changed, 223 insertions(+)
 create mode 100644 test/py/tests/test_fit_sign_space.py

diff --git a/test/py/tests/test_fit_sign_space.py b/test/py/tests/test_fit_sign_space.py
new file mode 100644
index 00000000000..06b09738153
--- /dev/null
+++ b/test/py/tests/test_fit_sign_space.py
@@ -0,0 +1,223 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright 2026 Canonical Ltd.
+
+"""Test the space that mkimage makes for signatures and public keys
+
+mkimage only knows how much space the signatures take in a FIT, and the
+public key in the blob that receives it (-K, the key blob), once it has made
+them. When its estimate was too small, it used to start again from the
+beginning with 1 KiB more, up to 64 KiB in total, and made every signature
+again each time. So
+
+- a FIT that needed more than its estimate and more than 64 KiB could not be
+  signed
+- the FIT came out larger when the key blob had no free space
+- the key blob grew on every attempt
+
+These tests sign such FITs and check that the result verifies, that it does
+not depend on where the space ran out, and that mkimage gives back the room
+which it works with.
+
+The tests only use the host tools, not the sandbox.
+"""
+
+import filecmp
+import os
+import shutil
+import struct
+
+import pytest
+
+import utils
+
+ITS = '''
+/dts-v1/;
+
+/ {
+    description = "signature space test";
+    #address-cells = <1>;
+
+    images {
+        kernel {
+            description = "kernel";
+            data = "kernel data";
+            type = "kernel";
+            arch = "sandbox";
+            os = "linux";
+            compression = "none";
+            load = <0x40000>;
+            entry = <0x40000>;
+            hash-1 {
+                algo = "sha256";
+            };
+        };
+    };
+
+    configurations {
+        default = "conf-0";
+%s    };
+};
+'''
+
+CONF = '''        conf-%d {
+            description = "signed configuration";
+            kernel = "kernel";
+            signature {
+                algo = "sha256,rsa4096";
+                key-name-hint = "dev";
+            };
+        };
+'''
+
+pytestmark = [pytest.mark.boardspec('sandbox'),
+              pytest.mark.buildconfigspec('fit_signature'),
+              pytest.mark.requiredtool('dtc'),
+              pytest.mark.requiredtool('openssl')]
+
+
+def make_keydir(ubman, name):
+    """Make a directory with the key pair 'dev' to sign with
+
+    The key is an RSA-4096 one. Its public key takes 1.3 KiB in the blob that
+    receives it, which is more than the 1 KiB that mkimage expects a signature
+    node to take.
+
+    Args:
+        ubman (ConsoleBase): U-Boot fixture
+        name (str): Name of the directory, which each test needs for itself
+            as the tests may run in parallel
+
+    Returns:
+        str: Path of the directory, with a trailing slash
+    """
+    keydir = os.path.join(ubman.config.result_dir, name) + '/'
+    os.makedirs(keydir, exist_ok=True)
+    utils.run_and_log(ubman, ['openssl', 'genpkey', '-algorithm', 'RSA',
+                              '-out', keydir + 'dev.key',
+                              '-pkeyopt', 'rsa_keygen_bits:4096'])
+    utils.run_and_log(ubman, ['openssl', 'req', '-batch', '-new', '-x509',
+                              '-key', keydir + 'dev.key',
+                              '-out', keydir + 'dev.crt'])
+    with open(keydir + 'control.dts', 'w', encoding='utf-8') as outf:
+        outf.write('/dts-v1/; / { model = "signature space test"; };\n')
+    return keydir
+
+
+def free_space(fname):
+    """Get the free space in an FDT blob
+
+    Args:
+        fname (str): Name of the file with the blob
+
+    Returns:
+        int: Number of bytes in the file after the strings, the last block
+    """
+    with open(fname, 'rb') as inf:
+        hdr = struct.unpack('>10I', inf.read(40))
+    assert hdr[1] == os.path.getsize(fname)
+    return hdr[1] - hdr[3] - hdr[8]
+
+
+def sign_fit(ubman, keydir, name, num_confs, pad=0, comment=None):
+    """Sign a FIT, add the public key to a new blob and verify the FIT with it
+
+    Args:
+        ubman (ConsoleBase): U-Boot fixture
+        keydir (str): Directory from make_keydir(), also used for the output
+        name (str): Base name of the files to create
+        num_confs (int): Number of signed configurations in the FIT
+        pad (int): Free space to give the blob that receives the key
+        comment (str): Comment to add to every signature node, if any
+
+    Returns:
+        tuple of str: File names of the FIT and of the blob with the key
+    """
+    tools = ubman.config.build_dir + '/tools/'
+    its = keydir + name + '.its'
+    fit = keydir + name + '.itb'
+    dtb = keydir + name + '.dtb'
+
+    with open(its, 'w', encoding='utf-8') as outf:
+        outf.write(ITS % ''.join(CONF % i for i in range(num_confs)))
+    utils.run_and_log(ubman, ['dtc', '-O', 'dtb', '-p', str(pad), '-o', dtb,
+                              keydir + 'control.dts'])
+
+    # With a fixed time, signing the same FIT gives the same result, as
+    # the signatures have no random part
+    cmd = [tools + 'mkimage', '-q', '-f', its, '-k', keydir, '-K', dtb, '-r']
+    if comment:
+        cmd += ['-c', comment]
+    utils.run_and_log(ubman, cmd + [fit],
+                      env=dict(os.environ, SOURCE_DATE_EPOCH='1700000000'))
+
+    # mkimage gives back the room that it works with. The free space which
+    # it leaves is at most its estimate: 1 KiB for each signature node and
+    # 128 bytes for the hash node
+    estimate = 1024 * num_confs + 128
+    assert free_space(fit) <= estimate
+    assert free_space(dtb) <= pad + estimate
+
+    # fit_check_sign also succeeds when the blob has no key to verify with,
+    # so check that it used the key
+    for conf in sorted({0, num_confs - 1}):
+        out = utils.run_and_log(ubman, [tools + 'fit_check_sign', '-f', fit,
+                                        '-k', dtb, '-c', 'conf-%d' % conf])
+        assert 'sha256,rsa4096:dev+' in out
+    return fit, dtb
+
+
+def test_fit_sign_space_beyond_estimate(ubman):
+    """A FIT whose signature nodes take more than the estimate can be signed"""
+    keydir = make_keydir(ubman, 'sign-space-size')
+
+    # 80 signature nodes of about 1.5 KiB each, due to the comment
+    sign_fit(ubman, keydir, 'many', 80, comment='c' * 800)
+
+    # More than the 1 MiB of room that mkimage adds at first (FIT_WORK_ROOM),
+    # so that it has to start again with more
+    sign_fit(ubman, keydir, 'huge', 20, comment='c' * 60000)
+
+
+def test_fit_sign_space_key_blob(ubman):
+    """The FIT does not depend on the free space in the key blob"""
+    keydir = make_keydir(ubman, 'sign-space-key')
+
+    fit_full, _ = sign_fit(ubman, keydir, 'full', 1)
+    fit_room, _ = sign_fit(ubman, keydir, 'room', 1, pad=0x1000)
+    assert filecmp.cmp(fit_full, fit_room, shallow=False)
+
+
+def test_fit_sign_space_large_nodes(ubman):
+    """The key blob does not depend on the size of signature nodes"""
+    keydir = make_keydir(ubman, 'sign-space-large')
+
+    # The comment makes the signature nodes larger than mkimage expects,
+    # and it is only stored in the FIT
+    _, dtb_small = sign_fit(ubman, keydir, 'small', 8)
+    _, dtb_large = sign_fit(ubman, keydir, 'large', 8, comment='c' * 800)
+    assert filecmp.cmp(dtb_small, dtb_large, shallow=False)
+
+
+def test_fit_sign_space_failure(ubman):
+    """A run that cannot sign the FIT leaves the key blob as it was"""
+    keydir = make_keydir(ubman, 'sign-space-fail')
+    _, dtb = sign_fit(ubman, keydir, 'good', 1, pad=0x1000)
+    saved = dtb + '.saved'
+    cmd = [ubman.config.build_dir + '/tools/mkimage', '-q', '-f',
+           keydir + 'good.its', '-k', keydir, '-K', dtb, '-r',
+           keydir + 'again.itb']
+
+    # The private key cannot be read
+    with open(keydir + 'dev.key', 'w', encoding='utf-8') as outf:
+        outf.write('not a key\n')
+    shutil.copy(dtb, saved)
+    utils.run_and_log_expect_exception(ubman, cmd, 1, 'Failed to sign')
+    assert filecmp.cmp(dtb, saved, shallow=False)
+
+    # The file of the blob is shorter than its header says, which mkimage
+    # notices before it reads the private key
+    with open(dtb, 'rb+') as outf:
+        outf.truncate(os.path.getsize(dtb) - 4)
+    shutil.copy(dtb, saved)
+    utils.run_and_log_expect_exception(ubman, cmd, 1, 'Cannot expand')
+    assert filecmp.cmp(dtb, saved, shallow=False)
-- 
2.43.0

