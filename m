Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0A6606A680
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tTjob7oG;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YBl3Bn6y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D37B340BBA;
	Fri, 11 Dec 2026 15:52:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 43E3sL7Sa08S; Fri, 11 Dec 2026 15:52:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4481940BC0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797004330;
	b=Oyax6qqwIurCAQ154aAmGIg5YWenDN/FZviiBVSWqZHg1/4COE4Y4zEaspSlSueW1F36
	 FWiYkx8EZ3V6S4sHLQqD2AbQ5Gf/KopvB0RHKxEbNjDosSG2bhmWWNg3heFngbYSeaqyy
	 4QRCGFj8cE5Ij2Bo/JNUFOnmv45sJRCoicmjQXycbv7DHWOb+DGSMLmPtQgEK0vte7XoO
	 C6EZtqZYZ5sAqkjLiNESQFCHgTx8Nwa0f3YHaqdSdx+TVcQ3zSChzkoRgTyb3qpyiuTJH
	 d+4RVgwwTErT8nAdKLZ1t7+AtoL94iQMgw8nruoqmth48o+h+EAsE+sbDJZr55vOg6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797004330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DwXIdqLtsdTlYaGpmZrTBvyyZxbHHTo8TPU1zcnfzt8=;
	b=fu7s5oWyfGVtHstTolsQsti6U7XRjU55rwt08nSO92OYNmDmb609HZyk7Naghwdv5FbD
	 zsRYgkvUwwjQscE2uQ9cqF7N+05UnL138zNPGX1/3SZ/bk4rxxbp1o7gYOnlc3zATxbKv
	 a8gr3B9amIkQcBqy1pqKOh7Uw/15Y/w7TMuk5YI5M9BVKB42bdtnrL5rTpWCc3Y2u1juT
	 yALwEV8w9LQLrA6dp9x0X3++ccKfZP4fRtlwnIsRweB6PaUHfxi9s+jImyMs1twungDr/
	 2JHPfTg5eyhOnHxFjwOP1Sin2dsuLT2HiNlAEalf1N9xwvmAg7rMiU1aahYS+tg4qaw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797004330;
	bh=DwXIdqLtsdTlYaGpmZrTBvyyZxbHHTo8TPU1zcnfzt8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tTjob7oGj1UuNm31S3ge2OAItyOU70rt7n+wb10ue6XVMRI06wowOBMAIc6bxJZkg
	 oyYjJ/2q86+1NF1AQeqErkxTImc6+6rldiP1UWQ8D76kTDlPkdt6OTgu6d22W6s22A
	 a37JVV0832W9wY3bj2qQQ+IGsnRxTMUcxXAlOiexZDCy4ATGkaSzYKmmrOQj4hy+V9
	 R1PgBOmNx9eOnyfoBBPBbqu/TW4AvBRCHF4/8ZYLoQxwkOHhs7f/7sVnnb8TsyxGge
	 jWiKmm2FFDv1mVJmMyoCBJcWPJ7Kha7kU0iV7NmyXr4Jy4bpSm9qBcQaNeJsyb4zgr
	 MrLck4SMtDEhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4481940BC0;
	Fri, 11 Dec 2026 15:52:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C1B7B36A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B3DF6605A7
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hJM1fQMOuGSu for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB75260AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=YBl3Bn6y
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB75260AC9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 049DF1A1A52
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C5BFB60223;
 Fri, 11 Dec 2026 15:52:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 60F3E11ED0B95; Fri, 11 Dec 2026 16:52:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797004321; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=DwXIdqLtsdTlYaGpmZrTBvyyZxbHHTo8TPU1zcnfzt8=;
 b=YBl3Bn6yU5EySvr/nS+JXHc+7bAsJJOg/lel5y4p54zGCfXuZhZNhYEnPKdKsxn3wrS52H
 5Hnv+h9RKhI0SMWA5auRx+vykiUcdPDs0T8uQTGc827dgUNJHMHCpqoMBMHU/wBszjvq64
 uhNgnn4AVOHTcVOA6Wq1+DSzLrcHTPZRUOW8+dI32+vcpnexRKWty5viwNmtDQgP5sKhDJ
 lbYazqHQO0hWEmKYB2TK9T42pVXQ8L42tgFt9Gt6S+f3F/X5GBvu8bkmXxnRfbOwVlb025
 nJSC8FDaPP6pA8A73LZtpziWxcwjs0+PZOu3Txh3Ty+C5dnBsW9KQzPFxkTguw==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Fri, 11 Dec 2026 16:51:54 +0100
Subject: [PATCH 2/3] binman: btool: bootgen: support the zynq architecture
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-zynq7000-signature-v1-2-bc41c11c41fa@bootlin.com>
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
In-Reply-To: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2464;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=RsVYMETp1zRJGSa6Qh3XU4LsRGE2shvdt1yg8KhlPsc=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWTLyEgbxXXEMhpMmcK2S7XhfPrxoPCvfDnZLAZ7OxRyC
 vdHBa7uKGVhEONikBVTZLngn1oisPiEcUp62ESYOaxMIEMYuDgFYCKW7IwM+2bMFjOVYSi4+PC6
 pNR6kf6snquadyKyY0Nqr17ccmiRMsP/mL6F2zu/Tp/RWT/hxKGVaflyM6ZubLVg0PON3PSsa+k
 LXgA=
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bootgen bintool always builds a ZynqMP BIF, hardcoding
destination_cpu=a53-0 and a [pmufw_image] partition.
Zynq-7000 SoC doesn't have a PMU nor an a53 core.

Create two different BIF files depending on the SoC (Zynq/ZynqMP).

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 tools/binman/btool/bootgen.py | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/tools/binman/btool/bootgen.py b/tools/binman/btool/bootgen.py
index f740381b704..ffa0ccd89da 100644
--- a/tools/binman/btool/bootgen.py
+++ b/tools/binman/btool/bootgen.py
@@ -48,12 +48,15 @@ class Bintoolbootgen(bintool.Bintool):
         the same: load bitstream, bootstrap u-boot.
 
         Args:
-            arch (str): Xilinx SoC architecture. Currently only 'zynqmp' is
-                supported.
+            arch (str): Xilinx SoC architecture. 'zynqmp' bundles the SPL
+                together with PMU firmware into a signed boot image. 'zynq'
+                (Zynq-7000) creates a signed FSBL/SPL boot image without any
+                PMU firmware.
             spl_elf_fname (str): Filename of SPL ELF file. The filename must end
                 with '.elf' in order for bootgen to recognized it as an ELF
                 file. Otherwise the start address field is missinterpreted.
-            pmufw_elf_fname (str): Filename PMU ELF firmware.
+            pmufw_elf_fname (str): Filename PMU ELF firmware. Only used for
+                'zynqmp'; ignored for 'zynq'.
             psk_fname (str): Filename of the primary secret key (psk). The psk
                 is a .pem file which holds the RSA private key used for signing
                 the secondary secret key.
@@ -107,7 +110,15 @@ class Bintoolbootgen(bintool.Bintool):
         _auth_params = f"[auth_params] {auth_params}" if auth_params else ""
         _keysrc_enc  = f"[keysrc_encryption] {keysrc_enc}" if keysrc_enc else ""
 
-        bif_template = f"""u_boot_spl_aes_rsa: {{
+        if arch == 'zynq':
+            bif_template = f"""u_boot_spl_rsa: {{
+            [pskfile] {psk_fname}
+            [sskfile] {ssk_fname}
+            [ bootloader,
+              authentication = rsa] {spl_elf_fname}
+        }}"""
+        else:
+            bif_template = f"""u_boot_spl_aes_rsa: {{
             [pskfile] {psk_fname}
             [sskfile] {ssk_fname}
             {_keysrc_enc}

-- 
2.56.1

