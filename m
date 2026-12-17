Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638B4606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ulzU9Zwd;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ciWUU6E1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0396260B6C;
	Thu, 17 Dec 2026 09:03:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NoM8bGM4A5Yg; Thu, 17 Dec 2026 09:03:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2203A60AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797498188;
	b=TY+aP1pFSFeMdEc423M+/9oyAgsiOZQzdWq6O9I3Mo3yFSETzUCvbzYSWoQ6ZAsjiY/U
	 GAAWtMxwJXXu5c55vg/ujyzuQULcZxrUokDXo84gs/2Tfswm8Hiyh0gVz+5jodr2DlM8V
	 SbLGO/3+M1jUTlpmYeAcjtQV0AflejhCY5xnq7YBxMlf4ZruUMXAtH5Nj3ZuIS1/TXZST
	 D8q6bYMbWgp5V6GXE1xU19I/TqXt0dsYh+R2rjdlOJ8ZRwks6OqG0KyoZXCfZ0J1PPLH3
	 N0a2/ijbfjvmw6XUwlcxPZipai4xyVTVvBQhTIC3SJ0EeMguYvFczdz4oT9PwQ63HQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797498188;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rCx1TNUERFzck2QpTMe8vVi1G2DE5rXGG//a+AG9kIk=;
	b=ApBlklYQC0Ey3b15VKiqSdAOgl9X/dxK7EXrZeJObkoL1KUVdlH5mwIJ6PSd4PedE1Vx
	 qLEm0xMkBZ3wd3cMDEnlN8ctJwlcsKOD1MqGh5TbUG+kaiLcgLy2BjupI31s1VfWr+7gF
	 HH6weEJJTuvq69BD5stNcz8WaCGdczrda+dtYs4osWzOhYvsCSbYMiTNg1Tt3SbRsR8oD
	 mvzKThROcCGBFYtjf00Ph8LJgwVjUZKKGCTaItygYE8Demj4BlT8kJphVpekg6aWbyO8M
	 cIIoKpmqrXyIbgAbeg0wlPvX1Gn/J/u2jbwgCiZsA7mk6Z74z+1FQkk1u0LfQ78E6+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ciWUU6E1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797498188;
	bh=rCx1TNUERFzck2QpTMe8vVi1G2DE5rXGG//a+AG9kIk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ulzU9ZwdGTV4YhDwYGQOe/yFYvq5lKxhM+P1h1GXjIiu1asLhFjrg1y+MmTrnkE+7
	 lxP7qHc7iXeCo7vSOk8XhLfv59fKDDtePInwz6DLJV1DjUtXmJetGBoEMKfxRefSBv
	 drAN40JHfgKzJkcOi9w2Z7RvXcOSRFCQ1RWIEo0/OuguZjIytxDBQ1hWdNKjkzFXlQ
	 dnhVc/Onxafgw74eILPHVjcblWH/XHi6DDDgmhBASQ/QbLEa+x7jaqZw/iJvpRkwOw
	 7uymf/HuGsNcI7GAkiRg42RePziu2CKUfdJALEplL03y5ExR5Namrm7RI//tjgYnXQ
	 NnxwFOPtoHhzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2203A60AC8;
	Thu, 17 Dec 2026 09:03:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B6A9105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 413AE60A6F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J0e6YR6SNPx9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:03:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 04AC960645
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ciWUU6E1
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 04AC960645
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:05 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so312223f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 01:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797498184; x=1798102984;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rCx1TNUERFzck2QpTMe8vVi1G2DE5rXGG//a+AG9kIk=;
 b=ciWUU6E1r/vYasIfgrwP2lJZEXdXYVv3R4cc/pnnavE+DTTgnd3aU217HS9QBmNHmQ
 KrHiRrFBFjpH2fTAIazFCGl+boeHGrqDHE/tWVrnqj14tVGV/Df9nFmHiCwS5VR7ieIF
 AK//njXeg9xUmJJhLUKXRL/Uq7FVOtmh8KxGjq/EBqjpQCdJGc+qDgKr95vUSGYQXixK
 /wHZ+kM34oRTWKFQ8nGpJEpZMzlpNxP1s5ab1Ynl3kTAXVGlX+fMpCQtDLvr19Ts3wyp
 gu9R7NbCQjLPgG5GtJdQr8AM1MJUH/eYV+C4moLdAyk38PX61Ivsyiyj36HrHUthc2g0
 btyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797498184; x=1798102984;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rCx1TNUERFzck2QpTMe8vVi1G2DE5rXGG//a+AG9kIk=;
 b=Mw93pQKyHAK+cUZQfjrVu37EYWtvyRqzldC0G+PCMCnzo6rjAjnqU2gHiCdo5I8Wax
 ++M74n2rrIJYJB5URvnE9NoBaa6Hi2KVF3T9bVW6LColbCkP/t4XNhpCOQy+Rx154FNT
 1gNqaGxLTvNfxvQd1VzzaGSRDchZBusiO2MwcCezamuCjEQXHNrvLBgrQcsLw4WCOIOU
 AdkkVVzgD2MOuUUNVT9j53vi5l7oZm9oZUdXmslwjx6M5xg8IOuk74mLwJ4BijcJ1WOp
 85gIunRUuq1VxikOCDpsLqtGABF15ZZ9yMZ401Nm00uKwgX/s/wUCrxHYE+vmWZDXJhp
 V9pQ==
X-Gm-Message-State: AB4q+uGA30l98Djh6kY0b00QT8ll7Bb7G/b6Mdylh9IgNPWzEMZgw5GR
 JbFBGrzES7f7GPCEO97xR5ODys35zuA5ajKLN/MGgaOqbyy4tmQaPSiII4hWuXh1ebtM87b+4BU
 qKock
X-Gm-Gg: AZFdTZeaFNHItYMxj4Wia5Sxc4W9T2yH+SL88VqekmjEwUkOcEwJDE95VgBnpP0DA50
 ACo+bmDHVc+ZFQ6IGzx6pG9DLtcEtqDRPxvKFiKikdVBUnSTifYiW8Iof2+Swc8ctfH1rUb+CCs
 CLV0H8Yqa3w0lKWF8V1AKUyhYHX9KRMcxGcjiCQvbAXoDqa5Zp0iMfHgugP5zlcJZxqZoxt06d8
 veoY4VUUitP8PPg1XEhguwNvt1kvpBUn/lbBdifkjiEqjipbk3JJSiQaw6t8OYi4SSTrppgDnq9
 bzy+GC5YdyduZd4YC01Jn71jOhu6KkQGY3vKjB1sV4CZW2Z84yqwPzN0LV0a+PRS22umt5bGGzq
 gLzR42qFCaySpSicn+dRT4wJPWeU3G7kXd+sNlrheUbNCXVXVTbEY9yoLhdyqHVoAfVVCzecg9Y
 PJhNKRUYt8LIDXT4fiLfM/L7eObAOgTEVfQj4RVK331k/omun+RE6xkHeJbMZ1orESA9u0pjt0Y
 RchLCMnnuY5ONyfjIKJh3M4nIz48sAauPCRCkTUeH6uBFBqMvaW/0Rd3f1wov7v3PoNVeSv/Yct
 v+v5D/0KyoIfuZsIheQ3uf4xyC5zI1M3oqNv7Ut3DBZPwZfeXBo+0bYOcZizj2WGP/JKvhWwWpt
 TenfpD6xw2F7YaCNm
X-Received: by 2002:adf:e009:0:10b0:4eb:79c2:7d8c with SMTP id
 ffacd0b85a97d-4ec1e51bbb5mr1512235f8f.22.1797498183529; 
 Thu, 17 Dec 2026 01:03:03 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec9c60c76asm371448f8f.6.2026.12.17.01.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:03:02 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261116173713.3487997-1-marek.vasut+renesas@mailbox.org>
References: <20261116173713.3487997-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] interconnect: Constify driver ops
Message-Id: <179749818119.547364.17826787103738132790.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:03:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 16 Nov 2026 18:37:09 +0100, Marek Vasut wrote:
> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ingterconnect (main)

[1/1] interconnect: Constify driver ops
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-interconnect/-/commit/a52fc7d838740bb7286e48dceea2764ef965837b

-- 
Neil

