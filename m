Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CD9606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sJkrbySf;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=KDfw2n3M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 26F3041134;
	Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TseOVbESDzOm; Fri, 18 Dec 2026 21:56:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76348410E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797630995;
	b=Al8Aa64sPfgbplgF9R8ClFdBjih/4QPjM4hF8DyPU7dHEjXp2oHxmfEPlBGDL/fb1qdY
	 F9sUUqig/aVmt3gsVhb+ev8EqzE9BRZ9pHO85p7ScCxPfpn6avLgh4tufxQTWcsEXUISu
	 1EWQ+ZyX9KUZqEb2CtEV0qdbB07UR28iT88mXAlx/zH0cBsqhoQGOdLC6f1iLaqCtOYwa
	 wQeZFVuR+rr0sKb0yvoAP/PGsBsrqkBV8jA9mEdK2kyu7DCx47B6Qk4MRnqHjhvYyVHHB
	 Q1Aj1in78RDIPeu1t+S1i4+jv6WOvuiDqbQcjrNHUQanvUgFGHQkx/XpaDs28y2UFXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797630995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jG04xX8ywCZ7aR/4cNjqXHVvCZEbDB/KRznVWwS5VZs=;
	b=Vk7XP55n8sjAS02RBc6ruwfIbtpIYUNfclbSlVOjZ1Q/ypVyuHhmzmDkIe55ai4VjMSW
	 CIC7ffRveA9P5UZT+bP0NCM8qGMVCrDcniXrkqkN5Q/TOusOwYZpt/KhUqIYP8Kqw1Fmn
	 fPIJoWtrR1f0+BcP0gcNR5NQzjedQr4R7KeOGaOeYYmy2qeRtPjVFNLI1CV6rGYWRyIxx
	 w2kcnk4M4QbPUEDIK3FIy6sM+YqxghlpLzu1XsY9abuglhw9nxUUSO6m1OGNxbA5qCDwj
	 /kHOGuW5GJsLL0LwQEateHWO0nPKnqTHv+QxBVUfvGcGVNjqAk/gtsmMEzTSH861twA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797630995;
	bh=jG04xX8ywCZ7aR/4cNjqXHVvCZEbDB/KRznVWwS5VZs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sJkrbySfQQYKQ/f02Ixaf0rf2vq0hT2E/vglg5YAx3j3+opPhvULoqjqDESE7HJEc
	 l4Iqu4XpfUEELNt3XwPdQUYxSe1CqibyheT3JBEtCBSmF5Aqm7y44guUwMg/XMLchM
	 pUJQmsMWbuw9mqV1jfZsVmpafDic641uAAd5NBU1Rx5NZIqgUfJ38D2H8BuZ/iCLjU
	 d7kbp4YyAr4dISYQt95sdtePvdCcq+4A3CUwb1SQQRSDfrv6azWegl5Z1fXlkIJtoZ
	 vda0IKJ/vBGZbHClfKnVnYzagnzYDcSmXqY/HDmb3fEyCZGC/PxQ5mc7AvgoD5B82I
	 jYKMMeAAB6d4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76348410E1;
	Fri, 18 Dec 2026 21:56:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D879364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 831DB40737
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3PWi044r7ISI for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A657F40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=KDfw2n3M
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A657F40070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:33 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-486f013db83so895475fac.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630992; x=1798235792;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jG04xX8ywCZ7aR/4cNjqXHVvCZEbDB/KRznVWwS5VZs=;
 b=KDfw2n3Mz8XiG4iAxRNznbSdoMX91sw8bAFDPvB9SV4n7ml85XJ8GPcxTquyISoFGz
 U/AvG1Na71CTv9s48ei2NqvO8EBGkcXeBNqfmoLuYOYU5d5TaJld10C/Km5ObUF8GjkK
 z8DQj/6vf67LVX4dARb9Kbu/d6oRDsVII7q1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630992; x=1798235792;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jG04xX8ywCZ7aR/4cNjqXHVvCZEbDB/KRznVWwS5VZs=;
 b=VdsQd/fsuFDRugXxWFp+wtlCgY4GbAYf+0slt/xTcuqfP3HFcJZZGyU+I7qu4YFlNL
 VzpKhnLbq9Ypq+Ta04ppJGwyWZEw1Tw6eYUm53KjkVTI13dNlAh47922TCYnZy8hJQEH
 F7wGTnk5S1BJYAOy7XgnoUD4m5+pbTA/SL5Dbm1M461ogwNBGXJn9oRtMU0t4wdPo2FM
 fkOodyeUGOb9Xi9f8NSaypT4SyC+trNnGSkKojprxeIog5RrZ7Kc7xEuUN+950z1EfrF
 ZO0sDBP3/XZ4ljjOxxIc/glNSS/6CgTF0Rcpl705ae/ADjkgWvO1K1gfiWuA1GZZiTNo
 Q12w==
X-Gm-Message-State: AB4q+uHW5akdid8mh/hAejh8N+SUQfwe/9Jw5IKBgwZOD+1mAd9YU1BX
 3i+vIu16FfhtPLrUKW01ng2kRliNQQJNLuJFZRnyc0dRP3QriwjPqgtRSGjaOeXCBEfbBv25hdH
 prWZYVE66jcrT
X-Gm-Gg: AZFdTZdF62GLCPod6QUsbIqHMwsGgyGqi/4P4ZHV97TVpvv6UOStqBV5Kc1burPjCwL
 e1m07VXjtmhZlVrZbaeVPZMvqCVktYdDCxYqRuRJ1kk0uI1x73fDiH0g2RxrxhVMKTUWFR9ahpL
 +ojRiOUbAEr/RtC0F/Am/QApSbeaFzpYPEHH8H/LbS3CMIYOOJqIBnKAdXnQmpDg9WF4jwVgjdj
 ByQ/GZhIRfPDGZskX8beCguBZkxISV0VUCwLVHF3Oz6EsDbWvjfb3PhSZisZo3S5B9iW8TMg6Fy
 qeCbxrJDZXjsIKKaSewwYq5upu2EMYnKQ0/Pe6mI7qaYqwOvysan/399lngAFUL6CJG4v4O5MBf
 Dk6eY9d5ldkmN3Up7EfK04ui3v9G9hsTfCjhkfrJYOXxTuA+rjadpLAcJ1oxwtH0Iq/RWDr6LGV
 hc2e6gg0+hf5Bg43qS1/gN/wKqDbOy32TR4wESxANHjTxurHtFpckCJjx/fev3vCACQ4H5U0hm6
 avEP0V5DNWczc+s+1Ry/0hKMTveL70EX9xklaLqH7jZpHXB3SaQ6u76aDuevd9fLRvgeeOkz1yj
 4PwW03PxNgYZz2LdkzdXpmp19RdI2WvppI924aN7PlmPh6EZgEUsOn1uz0l+bJ4S4hKfqeHZCrw
 axNuYBsoF/+KEBh2BvuHuXOD9VniRDc4GVcuOUAZxzWFyIvCckzvDujBHQ83/H7MlEfukjUP630
 wszfIPuiQ15Av3GeiwZPKjRDIURLU3WkbqjuqOEUj2KI5XciHE7PyqxjJ6MnPzh3p6Zd27e1w6
X-Received: by 2002:a05:6871:4724:b0:4a6:f51a:7f67 with SMTP id
 586e51a60fabf-50c8f4b291dmr5170276fac.43.1797630992228; 
 Fri, 18 Dec 2026 13:56:32 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:31 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Stefan Roese <stefan.roese@mailbox.org>
Cc: daniel.schwierzeck@gmail.com, teng.wu@gigadevice.com, 
 gigadevice2025@gmail.com
In-Reply-To: <20261218102255.1523541-1-stefan.roese@mailbox.org>
References: <20261218102255.1523541-1-stefan.roese@mailbox.org>
Subject: Re: [PATCH] mips: gardena-smart-gateway-mt7688: Disable
 SYS_LONGHELP and ISO_PARTITION
Message-Id: <179763099102.1640626.7808386335682678564.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:31 -0600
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

On Fri, 18 Dec 2026 11:22:55 +0100, Stefan Roese wrote:

> This board is again very close to its size limit (only 10 bytes left
> on next), so that adding a few SPI NOR flash IDs breaks the build.
> 
> Disable the long help texts and the ISO partition support. The latter
> is not needed at all here, as there are no block devices on this
> board. This frees up ~17 KiB.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] mips: gardena-smart-gateway-mt7688: Disable SYS_LONGHELP and ISO_PARTITION
      commit: fdeb7d6dbe8dc8cac5063c6b7e2f42e0067855a0
-- 
Tom


