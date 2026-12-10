Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22F8606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z0xbPe8W;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=L8W5TzqZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CBD660AD4;
	Thu, 10 Dec 2026 16:09:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwH9G-iwHgRt; Thu, 10 Dec 2026 16:09:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D15F960A4D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796918952;
	b=NDcWa56hYpuSTqu+a+xeQhAbpOBgsXVRqRKOY3bSuBq8dg/KY5iXOgo1OC/xL+Q2AJfY
	 rub2lG/WVfqQ7KKesOWGsX9qg5LTNA5yIk/e4gk4ZhBWtc+iwTOF0bp1vKQO7owm2NG7y
	 QpVxWqAlA7nqj2nF0DMa6aiXVCMPlvoPNfUOTp0ayGvFfTqKU4x/4DGZdqjrK+/3cP3zd
	 0Iprt28VIsaIdo+3ZNz+ahMW5BaTfZzVVi0g2eTJquxML4rx8V2o/iPm45XwD6lO/yPVO
	 N8ao1jnD5qinSBiMMeee2FbgvNlaXG9UdtLhawyBo4jN6VcEk+LKWDhTDFs2TDmMQpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Virus-Scanned:X-Virus-Status:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SfLGVZpe5c5SBdTPrgZv6KYyhSLwRbr5Au1d5Bd3C9I=;
	b=d0BIOciD6EIjpY7OsmIEcmAw6kQmk9hC6bnEVA2udQ4+SM5vpmAaOR0/1AcbATAFp6qN
	 SW4EZODQ6lPhGEXPz5EnVxuPrtrcxs9g0wdn7SQfnR/7QLvuznlGDKzGs2z4Mux34+u6Y
	 FPubeMDVAVn1jXsmzF5zP9m85uJcF4qxiD4/dfR5VrE7Y6NCTJY9Wb9623lfVWchulSjd
	 1DqSNFbL2F5QkyshDF3PHial0bBJu3ZBz0ZrM+suqy6Cqzlx7tWxEvIiSHhR7WzSsUGnI
	 v8c8YHJSbfssHUi8GQi3Tv3RyojLjkYFI4bbmdjvuqawRtDYddcH+KWSfMR0dgS/k2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796918952;
	bh=SfLGVZpe5c5SBdTPrgZv6KYyhSLwRbr5Au1d5Bd3C9I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z0xbPe8W5ZKcmbUPjwbh006DojFsRopsIaPxTerzFy9bNsx45+JWLrkAkzB2tOUgz
	 m1FBBJ47YJN+OYcbH/S0Gt6FjRVHerpAjYbQSI+y3rHNCPpwprEAq3IMgh85hQjZL1
	 Q1Ll9QUBrTXMK9vBPc3HD/lj23wAuv4qm/sAZeHXl596ZUYKD0HkCZamLWBeraZgn8
	 fPyL+N0eFzlDVPkHiJCfwMlHI/7d7bHFrQfF7/6PTAL8M8SstKWpS/hYjJXH9yNkI3
	 dkqTV1Rj5cvtWW2230C02XNOxgmE4iYEGk6VRqZbXoSBKlDZjeISl0LNH9HKZZ0tn4
	 ymCg1+3i+bKYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D15F960A4D;
	Thu, 10 Dec 2026 16:09:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6437136A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:09:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 52B6E40B0E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C2l3PjZMyjA3 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3398440AF0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=L8W5TzqZ
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3398440AF0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:09:06 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id CBC1B847DF; Thu, 10 Dec 2026 17:09:04 +0100 (CET)
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 1AF6F83108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 17:08:57 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=baylibre.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=glaroque@baylibre.com
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so14750425e9.0
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 08:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796918936; x=1797523736; darn=lists.denx.de;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SfLGVZpe5c5SBdTPrgZv6KYyhSLwRbr5Au1d5Bd3C9I=;
 b=L8W5TzqZqgwi75Wda0FS+cd4iHuYUri9UJAHOtCFCQcx6KKywlZ3VntrKkmgsP6uZ+
 Eo11hUpPA+hH+emLfSByAbD41X8zIhko+f0qmw6YLmuaW/dXKQ48V37901gZxRCCESVq
 tD2AOmTqR2Sftj+lUHKXJCcYgcDLaFFuniAG9zRAuA1/8qsqO8vbIUxzlD3OGkDXtmob
 cK+gBfm/FxHeeY4gNxSddt3ROof9Sp8AKRtBBIRu2DH/lz4eVhSI8r9m8zErUAoVbwV8
 TJqHRUcmlVn84nmvddGR1CVlf+U3BnSIbUA6UkUVX2oefObhGxOCwVEtUhwc8J7T6BKY
 mqiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796918936; x=1797523736;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SfLGVZpe5c5SBdTPrgZv6KYyhSLwRbr5Au1d5Bd3C9I=;
 b=RNpvYqWLcxHaVN3VwtMCl50NVASN2P6WEn2gVnAtO9ynNi3hACbmObyCNoV+qgOLGA
 IE3t/Wefx1mj+0IoiGU16eIxcdq+D/dCOvCPsHL7t/MUB6A1NZDU9UAb0BlzUOA5gThe
 gFpeAkg+uaqF2hgUy7p6hLkPKJNpUr5kHT/aQzLj+fcOS16JmiY2CiiyIhfAEWOrB91H
 bA5OPxzAFVuB7dsGoTXTkT2id6R5dMENS8cxVsBS46eaZ+rHYsfQ+nkMEKUzk3oCym2f
 WauWC4Iko9xl3TeqL3KkdJM3fXUdKgenhPcwT7ckoyTFmN4dC/56Fzyy4UDG2cBx9au1
 J/vw==
X-Forwarded-Encrypted: i=1;
 AL+hErGQxhfbaIuQTajJIoS9PkdziVJvycmZzu10FTStW5JwNkSF6noA6soJy3vhfJDWiRHZtNf8IN4=@lists.denx.de
X-Gm-Message-State: APuU4Z/RY3R1DT624vPRm6yqM/1SLfpi/vInesiYvUinD3SQPuFhNpCY
 PY/n61HlJ3bbBnsT89rGkWg9SINyJnz+Vd43U8uYctgQGwyPv6yKSw+o17XpZALI1jA=
X-Gm-Gg: AZFdTZcK0NIjgGlaDd2ySeiu+0/ID9wajMTeSGpc0+nGZYj7UqGwXOBu3fhb4xU7dVb
 6dxpkem9sfC3oZhXt5Q8tPPxRnHZ6TOwqiNqFmPKpW5KzRp9rKcjrSOo6YCeKyW2aiV/2wuZoVU
 /qjQUAhAwhzt5T3OQ/tl/yal5edwZeDPCRCG8GB+lFUekz408WfevUoXGNn4thqR3Creszf057p
 vLJ2N7VdSaELkU2y2dTR785DVJyt3Ao5ryb7Cl6FRoIVNYZU9RNcUB/5ADLyGEQM6IKCg9DcCfS
 RzjTUlBGH1P1rzq0gDt1vfssERCJQb0cKC7m1BN8mPQfQWv5gIyLIRqadMZ0zWbxLHgOZ20GL5b
 Qbzi4RYgV6H1CQqcq5aRFRrRZSv762Hq2ftJFPNy5NMXHB3zE/SrbSODlWBAQKIbRs1U1weGFzy
 eETs5U8WfITgelbppV1kiLoEJ7qcRSIcfOHUH6Fc6y4LfmXAdZ4nFC9Wd0R9scXhvZ2C14qHCDd
 oKDjLATd0hvWaOhYokJpHtrnLyrIB1IWUqxwdwgG24maGlfNMebqKkT36t7518tmWigM/dN0+J3
 vrCWVzd1S+Q3kgEN8NS2UlCkrWn3IWvtzpS3zIWuo4uo5KN8eaSDXhYUIUVysdgttgOQZEkp
X-Received: by 2002:a05:600c:5246:b0:4bc:ec0:db49 with SMTP id
 5b1f17b1804b1-4bc0ed0cc48mr120640155e9.10.1796918936449; 
 Thu, 10 Dec 2026 08:08:56 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c2bsm14529799f8f.5.2026.12.10.08.08.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:08:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] fastboot: Add
 board_fastboot_flash/erase/get_part_info hooks
From: Guillaume La Roque <glaroque@baylibre.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <treding@nvidia.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.denx.de
In-Reply-To: <20261210151926.134574-1-clamor95@gmail.com>
References: <20261210151926.134574-1-clamor95@gmail.com>
Date: Thu, 10 Dec 2026 17:08:49 +0100
Message-Id: <179691892999.1648284.13955577396524623892.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918935; l=466;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=5pOnDVwhQW17qhLp2IDpv0CcefT5g0jV/2fnqRaFDTE=;
 b=CPARn1/uilx+GxiZrn3/UNJOKLs7yzwFc7nsgRcEd4FZs/g1jk7KWaGuHj1glg77APx66Ait2
 bFaSwZo9jytDEjbWzneDAH7+jmI/ZBpK/GMfCTzDMdIfxGFZyLfFP2h
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 17:19:25 +0200, Svyatoslav Ryhel <clamor95@gmail.com> wrote:
> This allows boards to intercept fastboot flash/erase and modify/change
> behavior according to board specifics like AES encryption or RSA signing.
> Add board_fastboot_get_part_info to provide info as fastboot tool queries
> during flash/erase.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
