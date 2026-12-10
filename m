Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF33606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BJuRPxJB;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=q1H7jpnG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F7356061B;
	Thu, 10 Dec 2026 16:28:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VWxjfxbxxPYe; Thu, 10 Dec 2026 16:28:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC38D60AE4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920086;
	b=K5UrzlwrJejyz3QkFPt9v14V0G+o6z9atjULQdJCr9lQ0yfrbVM1BLXdGK1sZE1Xxl9g
	 7AX0TbugxW74AADMbOoroQhrky9kEV8YISKyI3pm/xR2yW4dO5K7dKkYDNY3FhpwtaN/7
	 +JO9VDK8ymK/t5E0jyEPqpb9XQrRyLikJT5RKpfdo87QXYTLyUQtULYriRcAQcvKcQIsm
	 vViXKYaPuc7IPL9v1GK4syZEkQ/9rsLCjck00U+AmnwBC0JfQibOMeTKa0WlKMJvxS9Fx
	 sooqsNgXAGY6G5YpUbbobyXW1igN6j8asuVErpWfxFxSOPKM4PaQIjp9fFmHl8IGK2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EESdtl3kch4HzL3FORvM3FLAl9KZ/iBlGjHCIGH4Jsk=;
	b=Dk895bOW45W48Zn+D5HR/8CML3V4iUS6n1cmwkg7W/WeNTqGLJQbEpPVmjdpufmJei1X
	 7nX08xBVpJOQpXhdzP4kyIIwf1nQt8orCpVokliVjoOEqx6kJxuCqcTrVnvsag3/RYv0I
	 N4tjUi/kmkI3VNiiMP74JjbBg+k0CAFHKY8NVs6aEiX0p3as5L5mLC55c6JWdz5k1GISx
	 +mM4Jpn+vF3DxYN3Klot7wFwPNfyO4UYA0yDRMlSnGLSvph8TdsUpfI2oBYbHCzEe+Y3H
	 +oDUD/YQhdkBRgRaMMNaEdTMbjx/TRiS+U+jpsoN5Hu2Uwc9OfSlxtdd8gIwNiCidRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796920086;
	bh=EESdtl3kch4HzL3FORvM3FLAl9KZ/iBlGjHCIGH4Jsk=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BJuRPxJB82PFYJ6eECg9st/1d+H+lFGCuBFNHY7foFWkScxFSXIU3+3HrkI9OWbpJ
	 wTfN3u6x9AxrYv83soUDs+1KLj9A2+LjjkJJR4ujcPnnIyspllPLDq+ep8yN/Ym3pv
	 /gGDdhzqFVpnsCwyktuEalQ3cx4uHIlHUBugfKUXsRbNBh1WJ9rqqV/Dw3LWeP5pOC
	 IgyiYVNWhQbaC9lIt0Mwnlp8HZ3b39cowNtX03fF3zZUYh1q3lImZlT7/k5JiAye+T
	 s1odcldjvD8489TlBbNxDqdaxlVpQKtn2YLAnPGZrr86sU66n/6fK/gPiCVNM30/R1
	 E2+nkKnNxUKJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC38D60AE4;
	Thu, 10 Dec 2026 16:28:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B8FB42FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:28:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9EE74400BE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IUk5tOkFJRbp for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:28:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9E0BB400A8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::a;
 helo=mail-oa2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=q1H7jpnG
Received: from mail-oa2-x0a.google.com (mail-oa2-x0a.google.com
 [IPv6:2607:f8b0:4864:30::a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9E0BB400A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:28:02 +0000 (UTC)
Received: by mail-oa2-x0a.google.com with SMTP id
 586e51a60fabf-4ae5a7c2df9so1560591fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796920082; x=1797524882;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EESdtl3kch4HzL3FORvM3FLAl9KZ/iBlGjHCIGH4Jsk=;
 b=q1H7jpnGtvPS8gR5ShZnLHMcn9CCJpMtYFUj+8fC6TKCRm6v3aSYkqwmKgkg4wEoAl
 3ZOvfs1iDiRJVi3zjpMY94hDVm6mCnERcbWdhALavDCUFqVfLs/QxLM63E6W1bQAYnhC
 shU/pc2lJ7q5IRimo9q0cS8I/qSukwel50xyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796920082; x=1797524882;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EESdtl3kch4HzL3FORvM3FLAl9KZ/iBlGjHCIGH4Jsk=;
 b=0MYqzpS+v892WCyPaGsJPK9RkvN0m/2IkCgUfmEbg9uQRk+NhD1Vp+LLzHvIsjmZq7
 VgqICzXIkqdYt6s6lb7wMji6WngL7vjRbPF8+Z0dZZUGis/J7K3vMJ2yig26rMVAmIPL
 LCtV4uQMEgqrXtVeEXO/hB4DwZ38Jmei65wCtIBDxJBXT+HsxTheto+CXfzM4EZAJ3nY
 3j5j3vp2kmcp7Mq2oLS9k0vZWsInluLOZTeQr074MDSC09HL2m3hvYyoLPaUZnxXzE2k
 Ra6c0WfUOobHhjpuIBYd5k2EHyHRXT24665jxjtBM3ZREWGixG6FvivQ/Qx9lHrz97Es
 3Ddg==
X-Gm-Message-State: AB4q+uEmbPYc+hRpZ7ob2rpduq98+emf4rs6DdMIGdYaryfv+uY+wlTE
 Ne0kq26XTM1AuIiabzrOWvjifDNqVDqGLNubFN+Prby79CPeU/JyBsQjeMx9PI58ncpWmQDj3r/
 cyFAC/GcaQF6px6E=
X-Gm-Gg: AZFdTZduY5R2Ndi+bWKL9DfkQZJA8TNKzdho7iSR6uOAEZKaWIeCQO5qfapkkxC4pWt
 M3HjxjCMPTisNdfWtdykJ8ta5qG7iDVeSc8eO7oOy/Ha7xHEKrAs3ypyM4g8zwBeK+rvFAbRkbT
 +61RxbGaO8ZG57Hm8J2OquRZk/KZ47JITHmlb48rai9JXP8RtMhLyBWcOF05U8PsaowEamf0V7f
 spMzYRrV4neuQUjvhZZwUaE/AuVIqf4sFwyiaJP/v3gyck9s2vni0j98B0MK/ke2Y9OLZbU+q8H
 3Q3/0yUD6wn7EgdTqlbRDqCTVDvlM3tD4Z60Gsi/x8F5GcTc6ub2nuMs9HRPkSZ/25XSM8xPJ+0
 o4nRPl8t4PNyX4hIwV8IVGiyO3EMgiVXgYuxbjIoc7AKKc4YLQJ2OL5ewB3oPKSlDVyMsL1V91j
 2tI6g8FT4X8J9cfureLVVT8L5DQnMFicUd0nVbLKJKH1m5lC1a0mj4lhNqauRFkqOdMLE5v3RER
 mX0HCtL0xovSsoNR0j4wz2Pif3HWJwapFa4QEGUZafKNLr1PyZBZ4c/y4fvjjuDw0Bxvyjx+tzz
 h/QxodrEr7nqKFzt+JYHQtQLdCF0jEPLxa+2T5gK5dS0a/ynvKDlPFmieZlyBZesaDudnBq9nmJ
 txXeMfdYy1SCOJ0VzN6/3UhNc07PUVxAodYDznLagpRTWb0i07o9qX24tl99h8LIoO5B55GM94t
 FMuger1OpNrQ/uN9/hOLYN2wOwq5+kIBXdbNZr+4WRUXFM+vV7DG+34e4MohiNqu0G5Hl4fXsKO
 MDI
X-Received: by 2002:a05:6870:c191:b0:49e:45d7:f3c with SMTP id
 586e51a60fabf-4f5135b7ef5mr5579234fac.28.1796920081960; 
 Thu, 10 Dec 2026 08:28:01 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1f0e648sm4511967fac.16.2026.12.10.08.28.01
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:28:01 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH] labgrid-trini: Refer to hosts by name
Date: Thu, 10 Dec 2026 10:28:00 -0600
Message-ID: <20261210162800.2986866-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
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

As part of cleaning up the underlying lab, refer to the coordinator and
PDU by name rather than IP.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 bin/sage/bbb-1-env.yaml                  | 6 +++---
 bin/sage/hb-1-env.yaml                   | 6 +++---
 bin/sage/pine64-1-env.yaml               | 6 +++---
 bin/sage/rpi3-1-env.yaml                 | 6 +++---
 bin/sage/rpi4-1-env.yaml                 | 6 +++---
 bin/sage/sage-exporter-bbb-1-env.yaml    | 6 +++---
 bin/sage/sage-exporter-hb-1-env.yaml     | 6 +++---
 bin/sage/sage-exporter-pine64-1-env.yaml | 6 +++---
 bin/sage/sage-exporter-rpi3-1-env.yaml   | 6 +++---
 bin/sage/sage-exporter-rpi4-1-env.yaml   | 6 +++---
 10 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/bin/sage/bbb-1-env.yaml b/bin/sage/bbb-1-env.yaml
index 9f79759b92ea..915bc5dd2d25 100644
--- a/bin/sage/bbb-1-env.yaml
+++ b/bin/sage/bbb-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   bbb-1:
     resources:
@@ -8,8 +8,8 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.9 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.9 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.9 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.9 i 2
       mux:
         cls: USBSDMuxDriver
       storage:
diff --git a/bin/sage/hb-1-env.yaml b/bin/sage/hb-1-env.yaml
index 6858213d619c..33f8de050bd3 100644
--- a/bin/sage/hb-1-env.yaml
+++ b/bin/sage/hb-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   hb-1:
     resources:
@@ -8,8 +8,8 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.3 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.3 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.3 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.3 i 2
       mux:
         cls: USBSDMuxDriver
       storage:
diff --git a/bin/sage/pine64-1-env.yaml b/bin/sage/pine64-1-env.yaml
index 9ad5a56c6396..443ff92e3b41 100644
--- a/bin/sage/pine64-1-env.yaml
+++ b/bin/sage/pine64-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   pine64-1:
     resources:
@@ -8,8 +8,8 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.4 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.4 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.4 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.4 i 2
       mux:
         cls: USBSDMuxDriver
       storage:
diff --git a/bin/sage/rpi3-1-env.yaml b/bin/sage/rpi3-1-env.yaml
index ced8c46b05b0..3654c991ac54 100644
--- a/bin/sage/rpi3-1-env.yaml
+++ b/bin/sage/rpi3-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   rpi3-1:
     resources:
@@ -8,8 +8,8 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.1 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.1 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.1 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.1 i 2
       mux:
         cls: USBSDMuxDriver
       storage:
diff --git a/bin/sage/rpi4-1-env.yaml b/bin/sage/rpi4-1-env.yaml
index 24b81bc4571d..a007cb518f6b 100644
--- a/bin/sage/rpi4-1-env.yaml
+++ b/bin/sage/rpi4-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   rpi4-1:
     resources:
@@ -8,8 +8,8 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.2 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.2 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.2 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.2 i 2
       mux:
         cls: USBSDMuxDriver
       storage:
diff --git a/bin/sage/sage-exporter-bbb-1-env.yaml b/bin/sage/sage-exporter-bbb-1-env.yaml
index be82a5e58bf5..aaed996a34a8 100644
--- a/bin/sage/sage-exporter-bbb-1-env.yaml
+++ b/bin/sage/sage-exporter-bbb-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   sage-exporter-bbb-1:
     resources:
@@ -8,7 +8,7 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.13 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.13 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.13 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.13 i 2
       ssh:
         cls: SSHDriver
diff --git a/bin/sage/sage-exporter-hb-1-env.yaml b/bin/sage/sage-exporter-hb-1-env.yaml
index 1b5bd3f1c45e..0836586e42ff 100644
--- a/bin/sage/sage-exporter-hb-1-env.yaml
+++ b/bin/sage/sage-exporter-hb-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   sage-exporter-hb-1:
     resources:
@@ -8,7 +8,7 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.7 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.7 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.7 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.7 i 2
       ssh:
         cls: SSHDriver
diff --git a/bin/sage/sage-exporter-pine64-1-env.yaml b/bin/sage/sage-exporter-pine64-1-env.yaml
index 34b3409904b4..cb7afc083fb1 100644
--- a/bin/sage/sage-exporter-pine64-1-env.yaml
+++ b/bin/sage/sage-exporter-pine64-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   sage-exporter-pine64-1:
     resources:
@@ -8,7 +8,7 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.8 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.8 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.8 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.8 i 2
       ssh:
         cls: SSHDriver
diff --git a/bin/sage/sage-exporter-rpi3-1-env.yaml b/bin/sage/sage-exporter-rpi3-1-env.yaml
index b6d1b0bd7e41..07a6eee1a9b5 100644
--- a/bin/sage/sage-exporter-rpi3-1-env.yaml
+++ b/bin/sage/sage-exporter-rpi3-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   sage-exporter-rpi3-1:
     resources:
@@ -8,7 +8,7 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.5 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.5 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.5 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.5 i 2
       ssh:
         cls: SSHDriver
diff --git a/bin/sage/sage-exporter-rpi4-1-env.yaml b/bin/sage/sage-exporter-rpi4-1-env.yaml
index 79b4fb9d9c5c..7624cc9bc4c3 100644
--- a/bin/sage/sage-exporter-rpi4-1-env.yaml
+++ b/bin/sage/sage-exporter-rpi4-1-env.yaml
@@ -1,5 +1,5 @@
 options:
-  coordinator_address: 192.168.1.10:20408
+  coordinator_address: sage.sage:20408
 targets:
   sage-exporter-rpi4-1:
     resources:
@@ -8,7 +8,7 @@ targets:
     drivers:
       power:
         cls: ExternalPowerDriver
-        cmd_on: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.6 i 1
-        cmd_off: snmpset -v1 -c private 192.168.1.254 .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.6 i 2
+        cmd_on: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.6 i 1
+        cmd_off: snmpset -v1 -c private pdu-1.sage .1.3.6.1.4.1.1718.3.2.3.1.11.1.1.6 i 2
       ssh:
         cls: SSHDriver
-- 
2.43.0

