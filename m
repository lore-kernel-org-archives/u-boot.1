Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3855606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 03:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gWzHZGgL;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1WK3UbCB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B418E8083D;
	Wed, 30 Dec 2026 03:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nnmc_pfcmKEM; Wed, 30 Dec 2026 03:32:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 108D780849
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798601538;
	b=Vo/8bbQC6fXSRcIZ284RSYOISZzqlzb3Eer//xN69tun9efJRmbjA315VbdR9Z0Z4JTa
	 RqzvDB99gNgVaXMTfgYZV1SPwjolnVmVFfGGM6UpAjnzWpVOSSFzP+J0pb4sfUwa8dmUC
	 3qjCz9H3G485s27CSoqOIJ8C0k5O1oqqwb8GIF384P5Zs0g+P+00g2n8jnEXIuQS8vXkg
	 pgV5UW8no9PErNt/s9h+svfLLmUUqNKj8WSe+j9q4ot3MgbkN1lHkS89wxZ+HULNIt9py
	 MY9cF922q4o/jl3zZQxn1xl7w8IcC2XoDy/JdgqDIU+iifS9VAgvxE4zdVd/4apeJAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798601538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tW9lWADZu3gKzLUF43qQ3aNkSXsHe16ZEsF5nDx82eY=;
	b=FtMAzOJIvFbLFQKl1G2ZwSbi1v8l/HWSArTO4vffoByZ8xV9cU0bKSI4QEPykjH0z6aI
	 s3oGntybib80wpdDD+TWrT4rKpXJjfg3H6cVllbRDBT+GKLeX0Kvw9lCHcJKrbKCtWKcc
	 F7jLGr2wFutbxNpZGTTyDRjetPorLhrJ2tpLzhzMcZ7lTeaTUTr2vCCctwVHM7fOLIulN
	 5A387z87ffTBQetw69XUiFGviqgWZvqdSgGjsp8skKcqXz3BQCR/P3VjidESsN2dNMv/i
	 kJS0iLP3QmTFqVYsm5VPLHms0xJfQp2BN19I1BiAjHxIEnqjpBBENvEXP/+jTtVm6hg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1WK3UbCB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798601538;
	bh=tW9lWADZu3gKzLUF43qQ3aNkSXsHe16ZEsF5nDx82eY=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gWzHZGgLozUnLg06Q8uao/nRU9wM1C9EmNxoybkjiyN7BNNBD1ceKudZ1sUXuhn0l
	 w/8+GwSXz23uPRFwcYUxkG7aNVjrLBp82EGMVvt4+jpBUpLs1wipHX9mAuwfCqwEk4
	 mo1SzKYeQg66QprdXl7Ghv+aPtm01+BthC/PwRqIHntuJP8txiWkcaVbbXtRcL6xUy
	 eO6ZhqkphNmwEOhwc8s+3AzwG5J/qsEZF2LFgIMhonL8mVBNw3deWOeoAhNjtLhtDj
	 ug5CgcD7vOPDDxyu5iSMLGefx5YRc5jb0VBUuiTM51Fkc6qDwq/mrHtC0C4Vomy8Fl
	 8gPBLbmLjC/XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 108D780849;
	Wed, 30 Dec 2026 03:32:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E8EBE760
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:32:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA30A80849
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:32:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 70H7KJAC0pJ0 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 03:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 16FAC8083D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122a; helo=mail-dl1-x122a.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=1WK3UbCB
Received: from mail-dl1-x122a.google.com (mail-dl1-x122a.google.com
 [IPv6:2607:f8b0:4864:20::122a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 16FAC8083D
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:32:15 +0000 (UTC)
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1e1a25c75d3so21193c88.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798601535; x=1799206335;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tW9lWADZu3gKzLUF43qQ3aNkSXsHe16ZEsF5nDx82eY=;
 b=1WK3UbCBNAmq0TOGnRNaiDvQpQRLsM2JOL4STv0vsUkqq0j7Vdg8AlUUlzUXIQgeP2
 iURp2ZZ/DV089iQawr/489NCjgjtTDOtH4WCLBZbG71EBD2vNwSAj7MEX5TTnzHFMBHT
 uXYxJi6EKmkUSkhkPeqf0oVBQn9WXRMRXN6QF07TAinNDFMBshXuYMsuLeNicPD0UWuY
 fj7SbPSxpftDtyTuta2BgB02i4D03krzAqVNUTkx6A5weqs//J8FaB2mgoxoUcK8B+2+
 aupR/mCwSQmb1e7JKJKnEAGykLzsMHcsgL6rBWEqKw6MHxj5nRwo6P3Qv64ekz+M7bzU
 Crew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798601535; x=1799206335;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tW9lWADZu3gKzLUF43qQ3aNkSXsHe16ZEsF5nDx82eY=;
 b=ruARP5pyYetjc2gcKxtvDmu50WnFKReT+8PMkBIaNnxHnhqK9Ovlw4lL6RTGhYkGOV
 xpSehWod6rGQW1/hgrmH3dy/oBtfvZ1ILTNc8RdPl6kwaZzQhft0UzKC2DpQwxfPwgZg
 FibWBiTBJF9U9RBVyvB8GrCsJzMNciX2RrhALJQQU61hvhnWky3Oyoe6B1g7DWJKmXSw
 sX6iOtwOc3B3QhcrB1+nuGB3omdTTWyjeCvHEwpWJrucrGWRtOZNhIPenAjz4tLoNWMX
 i3M3N5Ta5wgI9F4UiDckbyyCyJ15hYUhIkxh2l9q+T8BEgotHQbFHjswo54N0g0TG9fg
 8wFw==
X-Forwarded-Encrypted: i=1;
 AL+hErE4UqHI4/SPqczIMUN5kcMoC+/ErYGbFwZmGfrz7jbhyFuxJb2uCR7J+djGIVpmw1MH8J+ljrc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFFX6NBil94end5J60MPGxv8w80dSpJlrpSZr6esRKUPSRn0reP
 BA0c3p1EPxTwStbFZXX08gnJjaNd4RYvTe+tMb+fY+XU5AQNDsNEv5o8HKEo916r5To=
X-Gm-Gg: AZFdTZeAD33zet2bmeyVJE1/DdZkCIHlKPupuZcprJx1GivUFpljLuku8reBsOaaA1+
 TzcuvVbRWJJ09tMO9aH7oQfNCZb/HL/8rDhEozlPdFUj0ajZQ41F6VzLoYQHuHqT027NdmkrNhC
 gSc8WiQt57143nXZRBQF2t2eTKKugEkdRHecI1eqF35dUBZtLGuyYDJ8VvD28aOtm2gv7tvwgKw
 rnIHb19GDRmSgF665A0tUiYf0yolKtnFQeF2ksPddgG3eqAfaCdyiqfAmDxMME4eArxucC3LYId
 xITNoKbYCOBkLLh+qDXB+RGoprZ9E8igDWRKEzi8DmdHYE/qltouseWfnx46kGC/GhxK4/GkAaq
 v1ZueOJnt4k+PYEJrRP+eQNsmmYoU+PT0RQYRAT/t5/a5D4AgrigsN6HU+QXBSgUlRpUiBgCiEf
 SANeToGsaRqVea4J5y41iU/uQfq7Rg+8aYbuCAx9xLXB5gYu5ItJaR1GIJ+4v8BQtz7rwsupB2L
 gCzRrseakVXOvoSyW4Wz8fzv3yDh1M4R3z6NexkFjU9mjGiClyEWVHeRGP9xge2mmXV6e1gFNPC
 UMD0niIQX424E+UVE8KdbBGjMZxMt+cvQJVLmLdJI1v1ORZ0ZCkJMOKhBTIh2r/22XtdBPJj62d
 BFwXyLfqYE4XYgU77N3wGBt+VTkiQrWg=
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id
 5a478bee46e88-38b23e5c3dfmr37171940eec.27.1798601534675; 
 Tue, 29 Dec 2026 19:32:14 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:7eb3:d1bc:e198:e589])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm80119877eec.3.2026.12.29.19.32.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:32:14 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 19:32:14 -0800
Subject: [PATCH next] net: dhcp6: derive IAID from interface MAC address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-dhcp6-iaid-v1-1-40c5fac49f58@wkennington.com>
X-B4-Tracking: v=1; b=H4sIAD17NGsC/yWMQQqDMBQFryJv3UD9DRG9inQRk2/9XaSSaBGCd
 zfqcgZmMhJH4YSuyoj8lyS/UKB+VHCTDR9W4guDnmRqolb5yc1GiRWvxqZptaWX0XpACebIo2z
 XrEfgbcH7tmkdvuyW84N9PwCCqnkndAAAAA==
X-Change-ID: 20261229-dhcp6-iaid-f7794a23644b
To: Ramon Fried <rfried.dev@gmail.com>, 
 Sean Edmond <seanedmond@microsoft.com>, u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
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

dhcp6_state_machine() reseeds the PRNG with get_ticks() and picks a
random IAID on every entry to DHCP6_SOLICIT. DHCPv6 servers key bindings
on (DUID, IAID), and this client does not send Release messages. Each
boot or restart looks like a new IA, so servers can allocate a new lease
instead of reusing the existing one. RFC 8415 section 12 requires an
IAID to stay consistent across client restarts.

Derive the IAID from the last 4 bytes of net_ethaddr using
get_unaligned_be32(). net_init_loop() copies the active interface MAC
into net_ethaddr before dhcp6_start(), so the IAID stays stable across
restarts without persistent storage. This also matches the lwIP DHCPv6
client in commit c55528ddd21a ("net: lwip: acquire and maintain DHCPv6
boot configuration").

Fixes: a0245818f7f8 ("net: dhcp6: Add DHCPv6 (DHCP for IPv6)")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 net/dhcpv6.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/dhcpv6.c b/net/dhcpv6.c
index 4fd32a4ad62..88bbc8da483 100644
--- a/net/dhcpv6.c
+++ b/net/dhcpv6.c
@@ -9,6 +9,7 @@
 
 #include <net6.h>
 #include <malloc.h>
+#include <asm/unaligned.h>
 #include <linux/delay.h>
 #include "net_rand.h"
 #include "dhcpv6.h"
@@ -700,9 +701,9 @@ static void dhcp6_state_machine(bool timeout, uchar *rx_pkt, unsigned int len)
 			sm_params.dhcp6_start_ms = get_timer(0);
 			sm_params.dhcp6_retry_start_ms = sm_params.dhcp6_start_ms;
 			sm_params.dhcp6_retry_ms = sm_params.dhcp6_start_ms;
-			/* init transaction and ia_id */
+			/* init transaction ID and stable IAID (RFC 8415) */
 			sm_params.trans_id = rand() & 0xFFFFFF;
-			sm_params.ia_id = rand();
+			sm_params.ia_id = get_unaligned_be32(&net_ethaddr[2]);
 			/* initialize retransmission parameters */
 			sm_params.irt_ms = SOL_TIMEOUT_MS;
 			sm_params.mrt_ms = updated_sol_max_rt_ms;

---
base-commit: a0f00016eacd9d81b8bdd66b6073587f7882bbdd
change-id: 20261229-dhcp6-iaid-f7794a23644b

Best regards,
--  
William A. Kennington III <william@wkennington.com>

