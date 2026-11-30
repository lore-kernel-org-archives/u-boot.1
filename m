Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA4A606A329
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YK3H/wiv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lJbxEufu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37E9180E16;
	Mon, 30 Nov 2026 17:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IvhOGETLn18c; Mon, 30 Nov 2026 17:04:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5893280CDF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058257;
	b=q5SggTEJEwCK0sIXkEgf87fCs+800cCqvT6K/DvWLbT9wsKq8CR8Z9f3JEKfCgtfpnB+
	 UEqRGmS1XbqkLDEPwjEUV2nAolGIdNxa1y0JX6KAXmd4vPaUdqMLrErKh4fKrxcgGxIaK
	 RTrfihAi6WvuKdQ5Sw1RhGH5hZD9BAqdUIor954fgRTpdpAQLKhDDTvHazhrfO5zXbsyg
	 s2wAgfUoGFyauxNIkFn6GFDtGM9jihQnwPz21BccMv5e8cXfLQcfQDxbmwhgHjXt8gl5S
	 X0QEpdIleglLrNM0LaCgZrVhElko1qeqXTrN2+3R513s5iPMZG41UaaGIW8P7JKPo1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Cx5msl32zee7Mv63MsS285LWE8YtZik0RMFTvhc/3Sw=;
	b=R1xRXPtKsSTMtCxQtlWEN8TJZQxv3c+hY5WSUxZiF175PJic8d8o6D0v2V3Ah+8DannV
	 wvcLVsx3RrSsXNy6Kph0ucxK+AfU+Rzy2pAaboBgJ9rx2RBpq5mU4Y8llmgA5CfdlRLuG
	 cSQ+1fBCbdGwzni5ctD2j1T0d/Di41mlCqHqseA66Tkemhs+JqZIxaAUuO7QXX2TCxm/V
	 ogcMO2sxlFOXzYENzxHOF03QaoVqQAh1xZOgrgs2Y2qNCvC2kNvYYXp1XFDKNPDNl7jni
	 17ZSIaXfNrse7i+K6np+K2lZHca1bVZNnz+DidYZELHfuHx/SdwgRpEZ8w8kf0Xgt1A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058257;
	bh=Cx5msl32zee7Mv63MsS285LWE8YtZik0RMFTvhc/3Sw=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YK3H/wivbyhZmvK/I64DzGbWwjz2Mrc7eP/uvSDl5SDN8g90VwCa0QAev8jb0Wpbu
	 kB8vI5fXyArkehi8EqZZ/Cel6Ur/lEn/AHbdqfJMQ9Yrj0RDcD+CyDBeaomWlGylG/
	 97uo+JFNws+DpMxjPzqtXzLBD+Na8XTBS7axEN4f7Fowhom4FhsPTiKP++SXIRIaTi
	 RS9EUuAqWQHw1mqBcKUc8dgphRPn8Nc5wgvrHwF16xz6BgqhrcKuiuxpk8tHiFTuB4
	 J2IlA8KruYYmEf3T3vf37qIXFgf17WfYlKPAS3xxIGDn8Mcg7Jt8ttMDXK5zyYVJy1
	 Fj3ahwQXFDMHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5893280CDF;
	Mon, 30 Nov 2026 17:04:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D22B26D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5F09C60743
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lPQuomlSpWAq for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D1A0606A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=vincent.stehle@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=lJbxEufu
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8D1A0606A6
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:04:13 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 00A6A1575;
 Mon, 30 Nov 2026 09:04:10 -0800 (PST)
Received: from [127.0.1.1] (unknown [10.57.20.172])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CE76B3F86F;
 Mon, 30 Nov 2026 09:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796058252; bh=2fMGEiI8gBvN2mOLzHpjcuCq1Axc2OKk4VkHfuLdNGw=;
 h=From:Date:Subject:To:Cc:From;
 b=lJbxEufuMJOnAEwP2RogRuSVMfDaZ7U9eTeqX8XKGL1giP1EEma+2WIS4z6+lHV2x
 vI0Q5bZ2uFMJ09/N0NKxBK9kaiiqaD3atLQxatdbLeWVhX2QHBvZBv+L20YUAz7cre
 VhZI9JrAtJ7u3smWh9LRe+F7B77yBN2wXltZoOLc=
From: =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Date: Mon, 30 Nov 2026 18:04:08 +0100
Subject: [PATCH] firmware: scmi: fix temporary buffer leak
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-leak-v1-1-9780a57cab97@arm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3ZzUxGxdozRDUwujFIukFPNEJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAIWhOrNoAAAA
X-Change-ID: 20261130-leak-2f1582d8bd7a
To: u-boot@lists.u-boot-project.org, Ye Li <ye.li@nxp.com>, 
 Alice Guo <alice.guo@nxp.com>
Cc: Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>, 
 Bryan Brattlof <bb@ti.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319;
 i=vincent.stehle@arm.com; h=from:subject:message-id;
 bh=2fMGEiI8gBvN2mOLzHpjcuCq1Axc2OKk4VkHfuLdNGw=;
 b=owEBbQGS/pANAwAKActJ+FZ2owaUAcsmYgBrDayKB+fnDxBzHTqZkgqmnZN39d8zDg6i/ud2c
 7RAP69F7MCJATMEAAEKAB0WIQTXYBSgjlpQEXB4KmzLSfhWdqMGlAUCaw2sigAKCRDLSfhWdqMG
 lKCkCACwsD8Aga3geJEGUA2bEouzGhyJJiCRBRZCYX90SwKC8kYvavuqDhQJ79U9KbZ2bkgWQqo
 E0Qv+PjWttcFna75PLfd4C/R0U/Bpv7nElj3lmPXma4HjCB561bNwKBHb6JTjxBzKcg8zIqaBIq
 BKXjXvlpDGaK5Ov8pnqsWM0GU5zJ1M8CbAaJItAZzyRNfN6t7oLzicGIAL3/XXTW2fzZ9WG+i4r
 w5vxhrZiVmCkFWGTK5s/6G1GmJHiJEQTYHT9R87V14Bq06UXXE5xoJ2+0U52KYE1jzh2hHQp8pO
 1/lxnmUgZhCuDvXcviCWOjqi/WJ9KLtOYz0+J3m2VXrRlNGq
X-Developer-Key: i=vincent.stehle@arm.com; a=openpgp;
 fpr=D76014A08E5A501170782A6CCB49F85676A30694
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When it returns successfully, the scmi_base_discover_list_protocols_int()
function forgets to free the temporary `out' buffer that it allocated;
free it to fix this.

This can be verified on the sandbox built with CONFIG_VALGRIND=y and with
the following command:

  valgrind --suppressions=scripts/u-boot.supp --track-origins=yes \
    --leak-check=full ./u-boot -T -c 'ut dm scmi_base'

Fixes: a881951c6315 ("scmi_protocols: update struct scmi_base_discover_list_protocols_out")
Signed-off-by: Vincent Stehlé <vincent.stehle@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Ye Li <ye.li@nxp.com>
---
 drivers/firmware/scmi/base.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/scmi/base.c b/drivers/firmware/scmi/base.c
index 7933d7ade29..ba46ada038a 100644
--- a/drivers/firmware/scmi/base.c
+++ b/drivers/firmware/scmi/base.c
@@ -303,6 +303,7 @@ static int scmi_base_discover_list_protocols_int(struct udevice *dev,
 			buf[cur] = out->protocols[i / 4] >> ((i % 4) * 8);
 	} while (cur < num_protocols);
 
+	free(out);
 	*protocols = buf;
 
 	return num_protocols;

---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261130-leak-2f1582d8bd7a

Best regards,
--  
Vincent Stehlé <vincent.stehle@arm.com>

