Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB20606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F21Imqvq;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=GjivZml0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 28B6D8129E;
	Wed,  9 Dec 2026 16:59:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uXsHP8SiONh2; Wed,  9 Dec 2026 16:59:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 408D38125F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835579;
	b=d0VHW1i5y2YRqsAs6kMA0NSfyjof8bZnNXHryZ68tM6nGAYKYlJldbgVz2j3SYWjcA0U
	 p7joLnSoOKeSU2Go/lH9kt4R8Se3pdWU3tm3vCF+lbhTZiA3wQ4Jj4GWupMNkFg19POWB
	 BshSftWRWzx0K5H0y5QRJcNvtppDEe1IBRZbolKOjBy7CjrSLykZ6aqPHQfVoF9dFdreP
	 DYNDNilgfyMpib74hBen4+Sxa1fdbZ3yTmPl9Yre57SJfrMxX+d7vYQX0y67MecWj3Zg6
	 oVQN4dCJjcna+NUvK1C2VylPYXB/UpZUGXzS+bnh6BVFeiBWVwc4EcI1SSY30B5vYkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xozXvqxG0WM8dF8iHTfjecECScFNBBqhKDXZQXi44rE=;
	b=MI+TvFd5VkcV51CPCmz+ZLWsYiCARGwP0Q9I9+dB7C28t/ySOClownOkLxPiTsCCmtZ2
	 /R0of6alswl5hMT1ZVHPHMBEMforuwjwO4TK5UgfjyFLjKx5y68Qu9iJdbPpBGZyMZxJ9
	 R5SCvGMDZqvG1IA6Z2H8HunIegxvuZzSPqJ/PvGhCYTmRvcMAKABlKbqJ6zTkjh/xWPK0
	 rSR9ezcMYT4GiakTVvEiTnG2rWwLeYBROtSGAxfqGRcxdvwZIBUe5AYCah/L5bp7ZrX8G
	 h6cOwSZFg89HxLbd2J6iP7aEI8zb348ybXAy+XqRYTo2tdwVyDimh+LpjYI/IIt3pLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=GjivZml0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835579;
	bh=xozXvqxG0WM8dF8iHTfjecECScFNBBqhKDXZQXi44rE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F21Imqvq7B8S66CDW+5P9uKM/oeRNI7TH7fCf6ty52GqFdI0pYGsvZGyVRL1ZQTJe
	 0FMwSjBcGYtuZHrLu+r3g80d+lvmLbAOyvN/8zfwCvmJeg8Y15Chm6jcn5XkbfQ5QB
	 fOX6Jw7ApZO/KFH0VQyGnlnOv3reug9OiQpJPfu13ocVz7T1guWoadVekDFFUGpD/K
	 RBfI+22VqoEHivtnRQYVJHhtN/+UdiLpD4QI930wrGW/3DEOtAsO4mUngxoe423f5f
	 quUF7BJsHC00Gqw9ljBqoS4BiNlTqUVmGVcKmSxZ2G8yUY8tPtfrppRup7LSXeq+BY
	 vwl5TkYNJrclA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 408D38125F;
	Wed,  9 Dec 2026 16:59:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FE561C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 803F8811F0
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AYBGcQHZ4itb for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DCC8D811F3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:b8b8::42ab"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:b8b8::42ab; helo=smtp-42ab.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=GjivZml0
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch
 [IPv6:2001:1600:19:b8b8::42ab])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DCC8D811F3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:28 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B61ll9zygd;
 Wed,  9 Dec 2026 17:59:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835565;
 bh=xozXvqxG0WM8dF8iHTfjecECScFNBBqhKDXZQXi44rE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=GjivZml0N1qkutefbpZLSFFAn2zzk3cfbOHWAlvKGCwwTT99anGg+4uDh1tatMvX8
 PqWxBvSqE0mV6Rzs/VLTpxlcYZkNTeZHIk4mBH+MQgmWZhoP3LSQucrcjEiwWmkhef
 8gDZ4I9hkuNYVHCs62fnABph26jWW/zcwkgNUW1WFeJeywRdmAgWKChKH9GGKYzj8c
 MCDKr0QLO62k+in6U1g3hNL0t4SO2FtxIcxu/6d6JgWCcH8na4ReESVohaou9T9+Tz
 DuSlpEzQqKx6bf+LJ3ej4jGQQ5iwXbSawtDKxM+PHDa//R0i8KcOglgtEidSbl1o+Y
 gRpwm42GQ1szA==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B46fhFzd5T; Wed,  9 Dec 2026 17:59:24 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:03 +0100
Subject: [PATCH v2 07/13] binman: test: fix _CheckSign passing with control
 DTB without signature node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-7-1063ff54c402@cherry.de>
References: <20261209-binman-test-misc-v2-0-1063ff54c402@cherry.de>
In-Reply-To: <20261209-binman-test-misc-v2-0-1063ff54c402@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>, 
 Ivan Mikhaylov <fr0st61te@gmail.com>, 
 Paul HENRYS <paul.henrys_ext@softathome.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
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

fit_check_sign happily succeeds if it is provided a control DTB without
any signature node. This is obviously not what we want to do when
checking whether a fit FIT is properly signed in our unit tests,
therefore let's add safeguards such that no control DTB without a
signature node can pass _CheckSign.

Note that no existing tests checking FIT signature is impacted by the
issue, I only hit this while making a mistake when developing new tests.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 2d8bc30b64bb..72fb4bed22ed 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -767,9 +767,38 @@ class TestFunctional(unittest.TestCase):
         AddNode(dtb.GetRoot(), '')
         return tree
 
-    def _CheckSign(self, fit, key):
+    def _CheckSign(self, fit, dtb, key, required):
+        """Verify signature of fit FIT with control DTB dtb.
+
+        Fails the test if fit cannot be verified. fit is verified if:
+        - dtb contains a signature node named after key with the appropriate
+          "required" property, and
+        - fit_check_sign verifies fit with dtb,
+
+        Args:
+            fit: filepath of the FIT image to verify
+            dtb: filepath of the control DTB used to verify fit FIT
+            key: suffix of the key- signature node in dtb
+            required: conf or image, value of required property in dtb signature
+                      node
+        """
+        # fit_check_sign happily succeeds if the control DTB doesn't have a
+        # signature node, so let's make sure there's one and it contains what
+        # we're expecting.
+        dtb_data = fdt.Fdt(dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        if signature_node is None:
+            self.fail('Expected signature node')
+
+        key_node = signature_node.FindNode(f"key-{key}")
+        if key_node is None:
+            self.fail(f'Expected key-{key} node')
+        if fdt_util.GetString(key_node, "required") != required:
+            self.fail(f'Expected required = "{required}" in key-{key} node')
+
         try:
-            tools.run('fit_check_sign', '-k', key, '-f', fit)
+            tools.run('fit_check_sign', '-k', dtb, '-f', fit)
         except:
             self.fail('Expected signed FIT container')
 
@@ -7026,7 +7055,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         # do sign with private key
         control.SignEntries(fname, None, private_key, 'sha256,rsa4096',
                             ['fit'])
-        self._CheckSign(fit, dtb)
+        self._CheckSign(fit, dtb, 'test_key', 'conf')
 
     def testSignExactFIT(self):
         """Test that a FIT container can be signed and replaced in image"""
@@ -7041,7 +7070,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         # do sign with private key
         self._DoBinman(*args, 'sign', '-i', fname, '-k', private_key, '-a',
                        'sha256,rsa4096', '-f', fit, 'fit')
-        self._CheckSign(fit, dtb)
+        self._CheckSign(fit, dtb, 'test_key', 'conf')
 
     def testSignNonFit(self):
         """Test a non-FIT entry cannot be signed"""

-- 
2.56.1

