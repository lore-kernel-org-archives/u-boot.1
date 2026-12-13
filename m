Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E564A606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 04:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LtY6xGeH;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gBaFgnEf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DDA46065E;
	Sun, 13 Dec 2026 04:12:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q2O-AFwY-77g; Sun, 13 Dec 2026 04:12:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 895AA605E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797135173;
	b=ZEfITXe55/tSZE1TaxMgx7enGzJI3diIw594gLOxEVQ4otorzxHH/4GZzJ/phItIAI9j
	 lHt/C+wvpZhqD/w70xsYL70aAr0//PKU3kWszhEFN17FEQ8scnb0+/OT/6VMD0dF5peQA
	 HLPtLm6lo4sqd4GRm7ABQFChfJyuzt9AWPpiqe/Px/NMVumCDCo2qSmDpfIVG7WopoCzW
	 Racz7Q2c4xFGs7iSNHu8cy11ZbEWs1lPEL7OpPhrbqnKKRaA05pWn1x/XjQxbc1Unw58b
	 roH3mU2NqGEVgz6tx8806pWE+5RPZe338j6pWuZ/iy7NrwkTCJfWrhe57Lp0ibDFdjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797135173;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0HyU0Ts8xmhY0SK9QbZWZuW91LYkPM0XNwcyoS6ZDZ4=;
	b=XkTUABqXHA0hv0E15XiCfe72/zel8Ax+JTo8u+WOgnzCeaXNKI0e2/kj5phMdO0F7WLs
	 +ZeKaaMVq9FC7Aa7143PW+dzNGonMyeRfcQNf/5Gt1OWJmc+sfXKuh3kUSP5YVc2GWPfZ
	 hiSw8lc9Mvzj4BwuombFXLivrxbLG3cj6m89B75H6Y14zv/jCe47NH3XzJjoRqXrZ6P+C
	 rf7AjYJOo2CjZeNMORona8ml5yU7dSygParbqHUtQEJOubRMjH5aY0H+7uI03J5snNqem
	 PxAZMiYHZuAy/x2YJbunj7I4EkBv2KqPBDmmmveMUknXy60+Hnjf4jmHP9/Y74QCBjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gBaFgnEf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797135173;
	bh=0HyU0Ts8xmhY0SK9QbZWZuW91LYkPM0XNwcyoS6ZDZ4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LtY6xGeHqAmroUz0odfaGw1W8OWxEI8AFelIWZ4dAcYd2qP/vqgo6SAQeEaGuqdas
	 HU/MsB01g+V5ES1VzF4xv+Aok4oS73pgDeoRrNyKxtAemdHPh8oUfXI2sF9Jf8LiZ7
	 icieRfUxyymGNkDXff83PZHoJstiy7n46kT3GrNPj2WqMy/hXxzTN23inmsxp+TxN5
	 IWJ45jhlTgQ8C1MfSlpBcg+Zt56JVd/CPnM3+hM7EK8hniE5SwCE3spjfcodqA4uFk
	 X6FQkA4wapfeEhy0p8p60xnQx280jRsFRRluXJ170uRd9IwIIad4vsfneg/dEsh+oc
	 9T2gaE2+d04/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 895AA605E8;
	Sun, 13 Dec 2026 04:12:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E922372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:03:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8B2D6062C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:03:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j0haOS4B_b9w for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 00:03:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29A3F6061F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=gBaFgnEf
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com
 [IPv6:2607:f8b0:4864:20::132d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29A3F6061F
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:03:05 +0000 (UTC)
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-3874cf7625cso2273278eec.0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 16:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797120185; x=1797724985;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0HyU0Ts8xmhY0SK9QbZWZuW91LYkPM0XNwcyoS6ZDZ4=;
 b=gBaFgnEfZtNvm6Fi3UY0cYejgBKqXNGGpNgp/bQCj3UzqfCrFNvkv/G+b0a8+9AhCg
 M7SSM0pCMca9jZrxIC1s6nrolbailnCZHpp5yRx0IXu67LEIe0n8F+BpfqF61lRGbYi6
 7rDe3E29MHW74JyCYpt50iyMrIP3YgiEEajk5824P9JnY8gUzvjXSp+JnBumDtc47+Ne
 YO/3B2/L3sqNpc9K81VXuALvhH8fFiPjn2ROkZ9ywUk7pfwMeni+wfAWveBZmKxSYngM
 dT/8iwM5qXK9p/PTvzrMvOIvg3n+joMShm119hYU6lYOM9N45sSNpK0HjYj2ijKAMmcx
 JhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797120185; x=1797724985;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0HyU0Ts8xmhY0SK9QbZWZuW91LYkPM0XNwcyoS6ZDZ4=;
 b=pl3FDM0APF4FmTH7qcNUYp7f8LOw42OBfAGcI0RONgUZhj9oI3oZ9Bv3uQvjKCmr4n
 d9S63ksWcfgpwZFCOtKcg6mnJ3ZcK1j7ZVgzMR7yUmnZfRMETAWIxGbx27PuX2XOazH3
 wbLhs1UfXrj8ETp/5ie3EDz8EbuzwC52+Rh/umwVFhlhF4jgh55Je/QhOPs08qdK283P
 yHtuBB+F71Irm1goDp+hmWxP4KfcFkiGGKUkly8kHQL5Gzu9ZwskbJVsTqKEqFinKPax
 LqJL7t/E//oGrCkj0wm0VWJf5z8CR36SibYh4Yjmravhu3YJLkVLgo1SgDJvn2O8EEna
 3UEg==
X-Forwarded-Encrypted: i=1;
 AL+hErGBc1eba5ZT/Hum6mgdv1d0oJF+kyuk3HR4U2xsq6y8EygeRVkZ8oxnv8VIRcbpCyEDGk5p8Lg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHOnMJsU+nQF+0cgNpgXJ0HMhwmJU0dHRQUBgwuH8XvTI944ltV
 JPAYwqBdDlZZ/8YPgkSx7HJtslTTVe9uQqX8OFhFKYVdcP8KDI7u3UM0mUeM18xXIw0=
X-Gm-Gg: AZFdTZeevgISvkYRdMBreTuK6Q/kFSXeWlUMDFIw6F+zPFha+nD3nWUTY82VxqJkwQ0
 TlakjQHwXIZEkSMtgh++foCHCsFjLaWjMvGgMTJVV5dGXD1bFA7GBuaP/OSm17Qlv0037Y/bnFG
 4q42KpN209kN/MSCA2+4P+j+ztxndWEWaB6YbEWgQvp4pDA28eHP3Q8zGkC9eATuFjCuYjB08O9
 pkvsb4H2Sxht4dIs2KeX+rYSrgWy4Bdo4UnPPiaow7W/DM1qw2iaptAs90FW6tCBxDSU9lgI5lR
 jbEgpkaAEMs4JC1ErlsTFkJiVvinYXWajXVXApdMrP+Nz2DNnpBlJ/OUFAtK4yk/GZwpcJSrm9s
 Nl6BWDAm2zuYG7YYwVHd4dn+ZpSm7h139ehknN9BOTw2OmGo3P/IXWWPvqrxBARLMx4HenpPx+x
 TTVr4RPyCfbQVRMpHIeeITqNjfsJzhCio/TC9kfTavaH/MiQEdmPcSxG0qO6o+hPpWGATn7Sess
 FJ96PyjKik3rJjWOstlEWwACc76wdViT6juoEsePbWEtUmE1eFXjPSNTvTBaYIl4UPgZ2RnB2R5
 1/ks00fKTVBgl/9iLX/nbU9PpkRvfpM4Q0bRHRljTlHzrQATFR2lKZxKhfVGoVFInLU7Gi6cwWs
 j/cgDy8BHLg==
X-Received: by 2002:a05:7300:8184:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-389fc921435mr2334683eec.6.1797120184797; 
 Sat, 12 Dec 2026 16:03:04 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:7d3f:6ead:9ae3:7cf1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7288d2bsm13344960eec.3.2026.12.12.16.03.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 16:03:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sat, 12 Dec 2026 16:03:04 -0800
Subject: [PATCH next] net: lwip: dns: guard dns_cb() against NULL ipaddr
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-lwip-dns-null-v1-1-58a1937aa289@wkennington.com>
X-B4-Tracking: v=1; b=H4sIALfgHWsC/x3MTQqAIBBA4avIrBtIkYquEi0ixxqQSbQ/iO6et
 PwW7z2QKTFl6NUDiU7OvEmBrhTM6yQLIbtiMLVptNEGw8URnWSUIwS03jpLup1t56E0MZHn+/8
 NIHTvML7vBzSPBpVlAAAA
X-Change-ID: 20261212-lwip-dns-null-4f4d4e17c48f
To: Jonas Karlman <jonas@kwiboo.se>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Sun, 13 Dec 2026 04:12:52 +0000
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

On IPv4-only builds, ip4_addr_set() treats a NULL source as zero. On
dual-stack IPv4/IPv6 builds, ip_addr_set() evaluates IP_GET_TYPE(src)
without a NULL check, so a failed lookup (such as NXDOMAIN) where lwIP
invokes dns_cb() with a NULL ipaddr triggers a NULL-pointer dereference
(at offset 0x14 on arm64).

Copy the address only when ipaddr is non-NULL, and zero result->addr
otherwise.

Fixes: 8d89b16ea4ba ("net: lwip: Use ipaddr helpers")
Signed-off-by: William A. Kennington III <william@wkennington.com>
Cc: Jonas Karlman <jonas@kwiboo.se>
Cc: James Hilliard <james.hilliard1@gmail.com>
---
 net/lwip/dns.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/lwip/dns.c b/net/lwip/dns.c
index df542e312ea..49064be9ad6 100644
--- a/net/lwip/dns.c
+++ b/net/lwip/dns.c
@@ -46,7 +46,10 @@ static void dns_cb(const char *name, const ip_addr_t *ipaddr, void *arg)
 {
 	struct dns_result *result = arg;
 
-	ip_addr_set(&result->addr, ipaddr);
+	if (ipaddr)
+		ip_addr_set(&result->addr, ipaddr);
+	else
+		ip_addr_set_zero(&result->addr);
 	result->done = true;
 }
 

---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261212-lwip-dns-null-4f4d4e17c48f

Thanks,
-- 
William A. Kennington III <william@wkennington.com>

