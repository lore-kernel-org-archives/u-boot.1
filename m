Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928A2606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p7Ka8dIB;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=HVl/ja8N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71206812DC;
	Wed,  9 Dec 2026 16:59:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CS_037KcEsa0; Wed,  9 Dec 2026 16:59:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 72C37812B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835585;
	b=iiM1PVXwmxKYQj4bOZ1LQWdwlBT5oAwcu13h5CsQx+xLpnU5KAbcoU8iZX768xv8ZV5K
	 bfid+aGyj6QRHv8qUfO+FHKPBXsWIfpcxn4sYNNPS1T2yse6O2Zo4Ida2frVRWjjZidSb
	 2UQAVFD3v+a38mW0s+0uaENkjHeBbAabGt8en65ugi9BDkZz5c87AGjhdBhU0nOJwsqJL
	 WUrD1r2Ww+oqPl+2HaWlBpkv0K5fo0zBEaYBs0yyPh/eTMRKJ0ulqr3O+RrbgKElz8Vm4
	 Zu5Io4BF74d/wSnEh0KuAW3JdWYu8PPUT3nEkALYku+kuvVgC80F0OL/GSnhnVMfj2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oc+HjRccP+/wTJo+g7t7yAkKKub8mk4Y+HXEdgHD6G8=;
	b=dUPTu46rtnvOZ/HONHtDu7/ACZ8PxZlvxwsZe1J57/kc4SYrjotuVix7opUkoSOvtK00
	 dqLQ4XsPX3jNWXbuX2An/7vEPOthusO9x+e5HdBZNWDfVPt7DmfmticuEHz4Y6HvnS30C
	 Ct0PaWk7gY3JUbA3uVbzsuPZCiq0JyYVLUohwTmGv7SzQ2nrK7dANbA4W+y44Qcs9B5lF
	 2RCC4sAKCDfd/D6Ws9t1gf884K/Z4z/6irpCWFU8QnUxhILjMLevys2M/jSFmlExw7vEF
	 ZfVL3w48Cyb3v+3E+8Gfzx/6ZmBXqDzZexyaXSIyr49NlhV3m2/iKkqzBegYWb6eYZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835585;
	bh=oc+HjRccP+/wTJo+g7t7yAkKKub8mk4Y+HXEdgHD6G8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p7Ka8dIBWpnGys3rZ3PgdWeTUK4oZczhIlwOGqm1oe7Aq09Bh7zVS4jZo3BXvZfnJ
	 Xwgl5DBWJYQCop6Gc13MlkMMvA/eNUv8iWhM5uIiSxYA2CYfHhni+CLt6kiKPvRABF
	 oj/NW/M7Txk62r718UToYhG3S81+pQmw9bKUFmYhhCp/i77nDJxv2L1YmF1Bz2S8dY
	 K+s9AXt1NMxBMFu/RyCzFmqVf7qVBeCxuo3l6H28GrgQuiFxJiffb0zcnbNMWLKUDU
	 Fw9wnnTJqfMH0/ibAyey/ID4cP1pzqkE5RaANo69wKRQPKOy177HHd7MmAL595Q9Jq
	 ECMUHpq/F7C9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72C37812B6;
	Wed,  9 Dec 2026 16:59:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EFE209E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D6594608DA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id soH-Ml9ecT5k for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84E5C608C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:8e30::8fa9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:8e30::8fa9; helo=smtp-8fa9.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=HVl/ja8N
Received: from smtp-8fa9.mail.infomaniak.ch (smtp-8fa9.mail.infomaniak.ch
 [IPv6:2001:1600:19:8e30::8fa9])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 84E5C608C7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:32 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2BB2rcPzykB;
 Wed,  9 Dec 2026 17:59:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835570;
 bh=oc+HjRccP+/wTJo+g7t7yAkKKub8mk4Y+HXEdgHD6G8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=HVl/ja8Ntg6YeknCrSfzgBZcBvMtwA0+OIJbX/6GvPkwm+aP0C7Dh9kq87sOnOK4L
 tZrHN3SXkaCwerw3yYC05cMyHZKNvgmXmFg0tNvyKVkIuzX03ZcAogKhzLkUZocG7R
 qyno/2GcOvpc5LTsIkbjBLQQXHo90HnBSz/+wtaqB6at4OMHyVuux88q1KPKd9nJvP
 3g0+8IFolaeUhjKK35mfJ9yki8XPeIWbr6Xv2/sOx3BMpBek8P+yfEbIwJ+qFwDZ0M
 YJ3IKpoAWbQgGh3//5jz0usNNYV8DVZvNUoPfOrKiuYNHxu3TwcMDg7ybGOxNzAUGy
 Cc1VV7vC2Zegg==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B90XYpzdn1; Wed,  9 Dec 2026 17:59:29 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:06 +0100
Subject: [PATCH v2 10/13] binman: test: verify FIT signature with local
 keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-10-1063ff54c402@cherry.de>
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

When using OpenSSL engines to sign a FIT image, we not only test that a
signature exists, but that it is actually valid. This is something we
aren't currently doing when testing signing a FIT image with local keys,
so let's add this additional check.

For that, we need a certificate that goes with the private key used to
sign, it is generated with:

openssl req -new -x509 -days 36500 \
	-key tools/binman/test/fit/rsa2048.key -nodes \
	-out tools/binman/test/fit/rsa2048.crt

and when prompted, hit the Enter key.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py             | 18 ++++++++++++++++++
 tools/binman/test/fit/rsa2048.crt | 21 +++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index cb0e99908640..c16c02bafdfe 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8456,6 +8456,9 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         data = tools.read_file(self.TestFile("fit/rsa2048.key"))
         self._MakeInputFile("keys/rsa2048.key", data)
 
+        data = tools.read_file(self.TestFile('fit/rsa2048.crt'))
+        self._MakeInputFile('rsa2048.crt', data)
+
         test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
         keys_subdir = os.path.join(self._indir, "keys")
         data = self._DoReadFileDtb(
@@ -8479,6 +8482,12 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
+        fit = tools.get_output_filename('fit.fit')
+        pubkey_cnf_dtb = self._PreparePubkeyDTB('rsa2048', self._indir,
+                                                'sha256,rsa2048', 'conf',
+                                                'pubkey-cnf')
+        self._CheckSign(fit, pubkey_cnf_dtb, 'rsa2048', 'conf')
+
     def testFitSignKeydir(self):
         """Test that the keydir EntryArg is passed to mkimage"""
         if not elf.ELF_TOOLS:
@@ -8486,6 +8495,9 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         data = tools.read_file(self.TestFile("fit/rsa2048.key"))
         self._MakeInputFile("keys/rsa2048.key", data)
 
+        data = tools.read_file(self.TestFile('fit/rsa2048.crt'))
+        self._MakeInputFile('keys/rsa2048.crt', data)
+
         test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
         keys_subdir = os.path.join(self._indir, "keys")
         entry_args = {
@@ -8504,6 +8516,12 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         signature = dtb.GetNode('/configurations/conf-uboot-1/signature')
         self.assertIsNotNone(signature.props.get('value'))
 
+        fit = tools.get_output_filename('fit.fit')
+        pubkey_cnf_dtb = self._PreparePubkeyDTB('rsa2048', keys_subdir,
+                                                'sha256,rsa2048', 'conf',
+                                                'pubkey-cnf')
+        self._CheckSign(fit, pubkey_cnf_dtb, 'rsa2048', 'conf')
+
     def testFitSignEngineSimple(self):
         """Test that image with FIT and signature nodes can be signed with an
            OpenSSL Engine"""
diff --git a/tools/binman/test/fit/rsa2048.crt b/tools/binman/test/fit/rsa2048.crt
new file mode 100644
index 000000000000..765d4a2702f2
--- /dev/null
+++ b/tools/binman/test/fit/rsa2048.crt
@@ -0,0 +1,21 @@
+-----BEGIN CERTIFICATE-----
+MIIDZzCCAk+gAwIBAgIUM8rV5BbpHXIuGWB1HGa3ceVl7LEwDQYJKoZIhvcNAQEL
+BQAwQjELMAkGA1UEBhMCWFgxFTATBgNVBAcMDERlZmF1bHQgQ2l0eTEcMBoGA1UE
+CgwTRGVmYXVsdCBDb21wYW55IEx0ZDAgFw0yNjA2MzAxMzI0NTBaGA8yMTI2MDYw
+NjEzMjQ1MFowQjELMAkGA1UEBhMCWFgxFTATBgNVBAcMDERlZmF1bHQgQ2l0eTEc
+MBoGA1UECgwTRGVmYXVsdCBDb21wYW55IEx0ZDCCASIwDQYJKoZIhvcNAQEBBQAD
+ggEPADCCAQoCggEBANVSJPYkAXwCNzHddMHmp0bG48xUVxcokf7gvrqhK3hhQEaL
+VsKWjzRTZrO7TwFPOTYnO/qF7P+a/MuEG8vdac/AyXm907FvWS9RDIotLDZuQzxU
+HRfWMawqwqPMCuD9ojxGSd+JpJzmO5raWrBQXC/ZEwXyO8gw3/UadMt0QJ4wVWBU
+VIWTMihwhIAcY+gZQ7FN/zErujTHhFc3MH73lG0ipNDkDP8o9UI5xBHkROtQFccX
+UjStiMmMcc7h1THF8OoVpu3rQTND9Hahm7nwLjLROtEj3yDiFU8FhqmKV1aNo1Cb
+UTFrhlpINWXTU5ewVb0ObzQ+p9bi1McKbie4KrkCAwEAAaNTMFEwHQYDVR0OBBYE
+FMO8uqyZV9TBMGh3tERS0WRxuCDPMB8GA1UdIwQYMBaAFMO8uqyZV9TBMGh3tERS
+0WRxuCDPMA8GA1UdEwEB/wQFMAMBAf8wDQYJKoZIhvcNAQELBQADggEBAAoFW67k
+WYMnYJ4AduJ7wUG0jHtTHygwvuJLa0ftybtXpGgO0zu79HEfvYQfZYK9RJ4jX/3R
+9XPFifOIacEx6c4ZXMVJZu6TL33na/qqfclJCGrtnC2HGY847TFQckR8Oia3rmTB
+SbNOcc3PIW4lU6BtQPm2JV78inmkxM+A3k1ZTAZtCzVWN4p6xbyZzwj1AoNBzLgy
+e5nKvehozKKM0R/4JL1YZ3HzAElu2WgCrdhZK7v09WVXi+1Z+E2Rm26GkvjrYnC2
+JawpXTuxMqz4ZP2+sYlVFB/PrKJVswCU+p2OSR1irxzPjKP6vsKd1FDjskW2Ycst
+Ej8HaazYJTco98w=
+-----END CERTIFICATE-----

-- 
2.56.1

