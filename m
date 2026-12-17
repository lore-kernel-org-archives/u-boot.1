Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2653C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iWNJax1O;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rz5g9nDW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 26E3081EE2;
	Thu, 17 Dec 2026 12:28:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hkWWP5e_bbfs; Thu, 17 Dec 2026 12:28:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4AC6B818E6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510490;
	b=cTfJGN+2aSgzzYk0zMzc49X6OPl3hM04Gg/cQQE6m+j5FsFJYpw7csT8S878XE5Eqyyi
	 qkZHR9tQO3ADcr2vc/iKbOqLIrxVYv/eVZ5MFzKNHBjVZFrl+awPQJDJx8Lvw3Qijy5NU
	 Cw3Ifx79QefM375FJZ0T4zexEGGG/Mh1iuR3TRWT4Jtkc857Ph3BT7zQkAVi1WOmeuGfS
	 NDfwsCCsx8/TIweOcO2DgRxUQoD40Jv/qxziI9K2/R5aWIlKGaGBa66gy8SpQw0/oyJE7
	 BCC6DLI8bF3f0WEv22vF46YTUQxte9S4hZK1N16vs+0YyGM3HinHavB3HPjK6MYAljQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=136FXZKaiPgXCa33J9qsnEMQo7I9YcRb8IOza9gZQvA=;
	b=K5R6baOjEM5wjfamd6gj63WbzH9IaqCd1NuC9+w2/gTEkFvSYqVuJAt1jhvB83g04f5O
	 Tqv6dM52ixPdH1Rl2qfbWYvVHRVayIY+BSGF4E3aRAxK3w9CHaSe+utkW5wjxXzXaAsRj
	 r7/HL6PdwqgPtPkbO4ClYCC5+HBRg2OPbeJGIh1juC2NgDUgYY0l5g1Ym+5nBSJulET7j
	 pkwd45dZe1/ek4KNNNd02hOnmCBeQ7z5Cf6l4d3R5zZT2NEvm8l5KCiYAfteOtlL7Rcc6
	 vqmUqJi5kk2RIcfa9TGA2/nLqcm12F8nDnKzbbeAAdvA86a5dy3FHhkPsBVtsuPA8bQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510490;
	bh=136FXZKaiPgXCa33J9qsnEMQo7I9YcRb8IOza9gZQvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iWNJax1OHbAGlShJmpyTN+zp+ZmkJL4YPbe9ViEV6Rfk/M2vcXQG6MAyhq0EXj8tW
	 UjS9/K1p50Y2sklwhpgflZZSTHndY49D8LgdVUGGKDA9ntIXw4f0qTMRpEGCMDiEhk
	 nQVF9JsUF3kqF4pse34rhO6nye8fvMgUmL6ddUdWcK3FLwVDmdVHwGyGik7zjcsMEg
	 nLeeX0bvxwh9uPEpG9fkLEaZRzjhyDiL438pGn+b5G0UVTXBvw8Id+PdiKbzSWebWz
	 A4VzYth2V2KX2GcqK7BllrMWkCgMu3vT9ATIiz/zMNKsozh60s77CyrnJYnBsSPqE6
	 uNeCZaUCNF/Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AC6B818E6;
	Thu, 17 Dec 2026 12:28:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B6A51BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0D40560B02
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qVBUqFGnbMbS for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 01BD06068F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=rz5g9nDW
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 01BD06068F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:07 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-491846221ffso493620f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510486; x=1798115286;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=136FXZKaiPgXCa33J9qsnEMQo7I9YcRb8IOza9gZQvA=;
 b=rz5g9nDWoMGGFdcVPS5aKHdJQ5aZwILWpr9XNTU8UWR7NDWq9JExSqsk83k8b+4DpU
 LO9/6lXOrdo1uWezuJRFA9cjzKYiLB5hqSGA3b5Wq1bheBn+FqmgX68zZ240CRFIjJMh
 +BQITP3kROujVlyCXNVWkLQYxydq5YnI3aXvoO82M/G8uIpLaU+qv+MBCl/hD0NWux4r
 k7QI9Qh7qj+pF5MWqMIieZ1lM1Bg+Lk70adrnbyelfJ1GI0uXayOQuazMQRalGGvEumz
 ziE3hfd+0rO/FNQBffDCva+ZwMizHh1OsoXM6pZ7XKbD0xNTG9YaCCRpIA1KAo6hglxr
 yNKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510486; x=1798115286;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=136FXZKaiPgXCa33J9qsnEMQo7I9YcRb8IOza9gZQvA=;
 b=mvAPDCfhY5rs+sEo6KQSNDtyJPhkIjDxJ2ptrZO56sWnVmnq41gDtRJH8Y4RKpHQVA
 zIUd8oV+36u/Y1qZSIYbicCf3WGY/i9U87iqtuQLnrIRe/Z7ab06pjfoP7Kz4tOh/D+1
 d40DiP79viPX2ovI004lRCu3v1t5Zknk6HbPoYxE9bNFGikafVHCPRpabxPQ0OVIpvqD
 q8vBMQMNmEoTNxhSQAi2bkhWTsnXxSMlqtPBXnJQ1ykzOWq49JAS5xSKbdBhRsbb584E
 0mI1p9ZdHvQIQUpuqoHaLZ2H6mRomC+UQH3zFjGdUpATYfYb2REbKuyGnqaCDDaZC/3k
 YuQA==
X-Forwarded-Encrypted: i=1;
 AL+hErHpgibDfsB3ANDAZMIZJPvRZu2QYV059FwOV6+gwEJN5uk1id76A6s2hx3X6IUFvple0SEkJV4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEm0tjQeHE+5MSPwQ/LnXblj6YS9PC+DqLgjJZgHGIxOZx3k0Ut
 xCU7dJfKn2Mt5VqLvSwrPBe0M3D82nUxTnPbJFx5+Sv15YAhORIYkhzs+N9rXQypuCs=
X-Gm-Gg: AZFdTZc4rtwl3IVJ3o0I0fAo14sQ19CtnLJrmY2fwHuu66a6WyGXU/udLN3UvEjYT4C
 3AiteIabNQkDpYvE+InsFyRe5rnKjOFwaIp4C8jn/Dug6zlYW0QGFsWDm1X8AfY4Sz2crydATDM
 MDi83DaQA/Hbedqo5fV3D+kBWSVTy5s/DujtIAAgTOZN4dYMoBuet9swG2jHEgpmcWZ9o7gJrjF
 yKX5lieRnc86lTCDJw+OFMAIqJiIvU2ypyvM3u6J6BjcWlv/lL/FQ6uLGtee2LF4/rod4MLT62A
 bMB7q1EXSb993yzoF68V+9m1Y0BXKY83PL8B2KPMPcFzYGE+ZlyhtkbgtAaSt6uFb9I4hHtL6KV
 4c5wVQ5MjMX6g2LJrJTnlszU4PWZcQ5JgbpztU1ZGFBAmt+sw5A7uMrAfEKAzmjIrXxubW57O8B
 TmPL8RFMyzANHEr5nKh+aYuqqPtLkbWXCrqJzkFva4OsJbw4vlwWXeaI0+zGyZJZCBKHgA6S139
 QRmnYE9AYOK/EpeIOk9hTDQ4W0c/Y9KzCO42SUs7cj11+n1CKOmcPzVoJMhOjRCq6poIMHwSE/5
 BbWMjKmyzqSEfoiDsDbbS7mYkadPwUG2cHOKYMPmKdmytXmBxv3Z1IQivp/IsLK2K6ls47dA4bv
 HcLdkRfnsVnGfrKDIg2r/OR1kkZhD0uUQFbm+GH8CFbthwbxIAiJApkbTUZlM0ciq/oIPdog3oT
 Dk/Dj6/0FkLONAh5BA3PMe9qwW6sdRNhQvaPs5MX4MKPLzsqk+lt5Cf0+FbtL/vRtz6ZMwKB4cv
 HGwxqdwRB0mOdwo3jHKyZUS54+bgTFis5uF6SCbeFvJVzhQZ+WpY44RCsNA3AEMIcoimg/+wD3c
 l+NDgPylhU6YZLjyETiyOwC23ZDKkldspKa9IbS1hXpYFWJ7H36qu77n3kyPUEtldxmYoc6JZC4
 3w74jKljSOe+W1TYpO8jjkoBrl5CS8W+idhQPiOCqGH0XtdOpUG89ouDQqgRXl17Gofw2lz2iOl
 agiLNlaXbgnw==
X-Received: by 2002:a5d:5d88:0:b0:4d0:6857:b988 with SMTP id
 ffacd0b85a97d-4ec1edcbdebmr2894403f8f.52.1797510485680; 
 Thu, 17 Dec 2026 04:28:05 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:05 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 01/15] efi_loader: check the NT header size in
 efi_check_pe()
Date: Thu, 17 Dec 2026 14:26:56 +0200
Message-ID: <20261217122750.2860410-2-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ana Bobillo <anabobillo3@gmail.com>

efi_check_pe() is meant to check that the image holds a 64bit NT header,
which is longer than a 32bit one, as its comment says. Since commit
5dad05a0e61d ("efi_loader: carve out efi_check_pe()") it checks for a
32bit one only, so the callers read the optional header fields and data
directories of a PE32+ image past the end of a truncated image. The
addition of e_lfanew can also wrap around on 32bit systems.

Check for the size of the 64bit NT header again, without wrapping, and
declare the header pointer with that type too.

Fixes: 5dad05a0e61d ("efi_loader: carve out efi_check_pe()")
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
---
 lib/efi_loader/efi_image_loader.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index cb5af68e49f3..b7fb1d383787 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -835,7 +835,7 @@ static bool efi_image_authenticate(void *efi, size_t efi_size)
 efi_status_t efi_check_pe(void *buffer, size_t size, void **nt_header)
 {
 	IMAGE_DOS_HEADER *dos = buffer;
-	IMAGE_NT_HEADERS32 *nt;
+	IMAGE_NT_HEADERS64 *nt;
 
 	if (size < sizeof(*dos))
 		return EFI_INVALID_PARAMETER;
@@ -849,9 +849,10 @@ efi_status_t efi_check_pe(void *buffer, size_t size, void **nt_header)
 	 * least one section header follows we only need to check for the length
 	 * of the 64bit header which is longer than the 32bit header.
 	 */
-	if (size < dos->e_lfanew + sizeof(IMAGE_NT_HEADERS32))
+	if (dos->e_lfanew > size ||
+	    size - dos->e_lfanew < sizeof(*nt))
 		return EFI_INVALID_PARAMETER;
-	nt = (IMAGE_NT_HEADERS32 *)((u8 *)buffer + dos->e_lfanew);
+	nt = (IMAGE_NT_HEADERS64 *)((u8 *)buffer + dos->e_lfanew);
 
 	/* Check for PE-COFF magic */
 	if (nt->Signature != IMAGE_NT_SIGNATURE)
-- 
2.53.0

