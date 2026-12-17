Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8899606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fITMg+sp;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ifPB1zPj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96EF060FA5;
	Thu, 17 Dec 2026 20:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V6oqWeEczX2m; Thu, 17 Dec 2026 20:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E06CD60FC7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538086;
	b=I+WXMkBhO0MD1lqeuvRST0Bx5taS0YIlvzChDnMQmJSCMFqu+iKf04xkoAg6q1WL5nbJ
	 PFVCg339yk9YPGSStGpwwQyiAr+jGOzUn1AOk1TrqKX8S/pNoOZOcskSpyrZ/IZlz/YRo
	 WXKuZH9at2kPqOeK39ZSJSWA658BhYY1wwG+WDJo6bFXR56dn3Rk67S90uvqKJtGSau3Z
	 8IP3OPu8EUXK+3qwDCnMYhzacM2XX30nI9G7KOy6DA62YH+ZIqq0eImk8NxtP5HJWou7G
	 oUtobN0Tn0n6XXlWq86XuWwqrXslnFBu6dUus5CKn3I5EzrrLbWSLkniJ5PqF5PajEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FwNy9mgFnXyRrXWxVMTwX6Zb8rO7PtJjyBFHvxf3GMc=;
	b=tN0seqDVPh2QntiH8hjNjFU7UbjqFhJhRtB70PRetYnTbdNK43qNAuer2ECJe62NjCqG
	 t65+L5AFaTEzATmoZv4UFDcb6OW6pC4G0O7REIs8hcETAXjcFLOw9gQ0sQT/fp8d3sFpE
	 Rmlv5niIMOxfojtI2xIj872izWqDA4QQaljVpF6Nj5qPvJchrEkv5WiJcsWmEyo8qQXj/
	 yaBgZsV5PuE/4eiBKicKYrbsWnET+6ythDVYmSWw0XiZkPTSyPovzUkDQIZuwsgmId/Mn
	 BaCm4q7XUkDMuq2JErDEPHKfrmBxZGerrR6pQB7zH8eo8qxdkUxX9ehfhZLQB3QTfvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538086;
	bh=FwNy9mgFnXyRrXWxVMTwX6Zb8rO7PtJjyBFHvxf3GMc=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fITMg+spfMNsWvAEmWFLvmJkx/PBwS9dN3tjiozUcUIMxuYp84YcikMS8Dl2jRiY5
	 B5ArGvwtVY9J00UHslGAxLkhF5QZwGm3W+s5aaJYXBmUpVv87XpDu4jcIFBSzDDRLs
	 bLoo9dUS8cKAuZYFhVDHh1T2MmWXZQxTdMFl76Adc8NbaK4gLyR18kcW0IdWbVkN2M
	 dO2pT/pqH6Gg8SvgQhOC5DMKL5yDguAOk8yhv59wCUg0jszW+Pd44WxfoAzMqkVrTA
	 UBktFeXZqWM6BTPQNz+oE4/V32CFDpIbHG/2xGn3Q2z9FZYPPDlp2MwQ6dIx4WX6jw
	 mMFKf0chRTKfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E06CD60FC7;
	Thu, 17 Dec 2026 20:08:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8391E446
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 690B4402A4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zSrzg1FI_x7t for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B1DC240284
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ifPB1zPj
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B1DC240284
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:54 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-4ada9579947so710338fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538073; x=1798142873;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FwNy9mgFnXyRrXWxVMTwX6Zb8rO7PtJjyBFHvxf3GMc=;
 b=ifPB1zPj0RCcDDr0DmTKf6+vZVU0vKxHIsXUUf3YeANbqzi7hWwXUKrCzwk4mU0o4b
 LCE5INKmyxAPO3CFCR8GQZxH7ckejoq8RXxy868xFJ3/kZ4CI3q7YAznchSLqv84YBPS
 AoNnOjddo67+HHEjdydcnpb5DBXvrwqfSZOgs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538073; x=1798142873;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FwNy9mgFnXyRrXWxVMTwX6Zb8rO7PtJjyBFHvxf3GMc=;
 b=ydFfT2rciG1pvX1WSk3IYVzXI6H+5JtlFnqNi9cJtVBJZ+jxGnbBL+mwr16lPkdsog
 b4stxaX6yAKsvCBbdOgzv2DotK7uoxPw7p3bVdLMA3m7hGHdL0cqHY0yK8dCurXu9Osm
 uLjHKOk9aOKqGnt7ecvjxNLgw2gAbd4YbWi5AdE9kDC/g5CsxyeaMJm8l68/wDwTUSqr
 NAlBa21jsmpZaGbTs1Z4XMxwCkhj2Rp/fsorvImJ7IiC98Va/zqxB7n5y8FZ7N3YPE5Z
 EWXolKWeB+xCgh8ffV+cVxY3f0zNpt7ADSXkqmQGOD/bz72v847ungoxN9+SwQMgL+x0
 WUIA==
X-Gm-Message-State: AB4q+uF+cPopJUNW5O/waSzpKyjUMWAVRrACqkSMn2F661Mlg1VeQ1FG
 Y4mA6t8tYR96aDdqpsTa8c+uHx2wwHMEIUcRos/wWNEs5B4Z7c+gkQZ6ZV3QZ0ZGVXoMEPNNSZZ
 JTGCmcGbZekXj
X-Gm-Gg: AZFdTZfKIOa9eZoVXAKp51+gpdFazftC2+J2lcryddz5ah8Xh1t4RR0W8HvNgImYf14
 j+tAJ0gfeISjHy2+pJpZwa6xjr3zxu2SlH0AYWBP9I1oD2D9kEj9bXFqCUYNMYnIe/Q9Yp+T+Og
 7MoeeKohfoMFm5o5AHshV6Y4ba0lp5ZSR9oCQeQVoM9hsY/pczazVTy7kMt6ycY35dVOW7mgHp6
 Ev8TIlQn3licgT8jgy5hKhT/vbZ1W0YuI/Ou52z8KdRoNdExMHlrCk/3xZbnpdlm9dq71Bra3Rz
 ML9+o86IwVu4i3u2kYXukBlt0ckt0WXYAO4cEAJd17Zha9G/RRd3Zi7+OCi/u2hCcZhYN3iLez4
 RAB+/L9ryQoynojBBZo0seHTJI0uPOVYwVmc++ecWiHK7dgRq42XImREB/OcJmFr1OoNdeqq0hb
 Ywai0YJi4FCL7571JWrQ24ngHE3TlsRbdUwYLwIqBSUynDfd+/cxhxWO8umr3jw6ELB0Li5jfQS
 kQwYm3lNSs5sYZNzwJGS5o2iFaJOZidhEwiem4tYcfXlvtnUCin0EeYFenuQ/Y1QPiOzqqSKTLh
 gpA0VPSb6qW/7tXo+DK42wI2En0XBwokUfZyzPaAQc5ddsx3x50BoM/fLpXM6t+v8uFNgaYw5VS
 5vTJLK1WtSbq5MMRcKArsi5W5OT/1gmxS8o8kAHgSuL/5mm3UrslmaeN5NdsN2v+Nlkp6YNQe28
 UDPRYj3svCalZGTeHpnhUaF7yV8pEFjIfn25JXV4kDoTWNlIkIqko=
X-Received: by 2002:a05:6870:e392:b0:48f:e147:afb7 with SMTP id
 586e51a60fabf-50c8f98ecf3mr2285103fac.59.1797538073299; 
 Thu, 17 Dec 2026 12:07:53 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:53 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Yann Collet <cyan@meta.com>
In-Reply-To: <20261126055917.1615670-1-cyan@meta.com>
References: <20261126055917.1615670-1-cyan@meta.com>
Subject: Re: [PATCH] lib: lz4: Support linked blocks
Message-Id: <179753807276.1207756.1358333324213089874.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:52 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 21:59:17 -0800, Yann Collet wrote:

> ulz4fn() rejects LZ4 frames with linked blocks, where a block can refer
> to data of the previous blocks. Linked blocks are part of the LZ4 frame
> format, and the default of the frame API of liblz4 (LZ4F_blockLinked),
> so U-Boot rejects valid frames today. lz4 is also considering linked
> blocks by default for its command line tool.
> 
> ulz4fn() decompresses the whole frame into one contiguous buffer, so the
> previous blocks are already in place: let references reach back to the
> start of the output, instead of the start of the block.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] lib: lz4: Support linked blocks
      commit: b9f1a0312e7d6edab9139b1daaa38ef36b75f4e0
-- 
Tom


