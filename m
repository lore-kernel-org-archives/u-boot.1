Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C97606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OPaA6JBG;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pZwVJhWn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64829822FB;
	Fri, 18 Dec 2026 21:56:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nxHRSiFLafSL; Fri, 18 Dec 2026 21:56:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F990828A9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631014;
	b=iBC1mQFZNalC7tmob2xjyEF9yoQ5lp4uW5X6GssviCFIddA7OEsiLe3O2NZg6pdG4Xit
	 ren9vPxz/yJoBCwx++9VTQCQIpvWz3fF0KLr8CzN+LS72StAB4IdVC3gxx7Sc4cp2GIAg
	 K/V3lU0eLtYjbD44wTMWgrZvX7kqJ4IriClKQdHq/6jaJbgY9kXsRa4z2JUn8zOZyq0ng
	 mzy6y7/mbMWN55nr6+pioPW5m1wu+GXRuxQwjKbF0zd4KpN1ZA2kLm3j/w6HUHq+p4HB6
	 yD9MLLcJODJ1Pkt8qiYz/S6QTnuUXtGldeZ20pLk3P3Hr9hPK2FucDYfsUDgRLygeWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=dO4IqN4qEPk5MltQ10OpFImybrlNwAosOjYp1j7xoxk=;
	b=Cb5sJP3Gpz8yH8lEUt88DMjiDb+VEQ/nWQAGep2H0UKATzw8RV1ibmPa7DX+FR5k7aWm
	 KrDuYEZQMVPKUijnHCywz2W7LmmBbqzEuFYL/9QzdUjcSlv/GGR8pMdICBLcOwnbAf4cL
	 UZF+h5lsfqp9NDXEAPZPKvqQa3vzMGFpjKpPUIZ41d17l9DdjVV6RqK3ebeDArnhofmxb
	 5KL2R1kYo+nQYwfnWD8Zlt2MWR97Msz0+i6cwWaV6o3vVsBLOUYS50escua33FX4baJmC
	 Yl19YM2HSsSIAz1lbi4iNwiXE4HW9tqhj+tyPD8HEGadU+Ap4N7MPkm7GUPf5VEb5LQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pZwVJhWn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631014;
	bh=dO4IqN4qEPk5MltQ10OpFImybrlNwAosOjYp1j7xoxk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OPaA6JBG3YziOc/G9WHZ5H4bnqgzaNjhOp4FQn8KMFCE4KoecHw8MInvKfwjwG/jy
	 6RCgJYQdI8hob5ts+dSYUhDYGg5MN2CYF8MYS2R3ICEaxiBWTdXLj1OUP4iy5pBH9V
	 EhQq6v9B/7IqbH52PcZEiFyFvm1OsxWEF0yxYjWsM/MTXPf/KUN3FWMrkYdaZHdSvi
	 ttkY2ejIh0r25ujIurf/s0JGNI+G14BZLjXWh//ey/FILABwYlu/b7ikbUwcbuQrhV
	 XO7B3O6Z6hF77QnquQTRbp98EZqio2tMhFQJR/Jd/WNTXHXaQOq1dNZLYSCoI6n/00
	 HTBZ9QF5yXclQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F990828A9;
	Fri, 18 Dec 2026 21:56:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E53FF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 236B382751
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eVBlWJAgvet9 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A59F82735
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=pZwVJhWn
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7A59F82735
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:41 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-720bbdbdbfbso1498531eaf.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797631001; x=1798235801;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dO4IqN4qEPk5MltQ10OpFImybrlNwAosOjYp1j7xoxk=;
 b=pZwVJhWnNtT6WNkyJSkbLPanCgzqhksbBJvn0NqPtj7usLXqRcPNl9yeFyx/R6uZPB
 CzTYHmqnoEGBHeOI6ciLRWecA9bTnC1WlduAVRjWi88X5+uqkqnHfHYKZfQOh4s/ZArg
 L8MFjIUMJ5lf6SlfLGMbEY1soYFCzs5fEuI7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797631001; x=1798235801;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dO4IqN4qEPk5MltQ10OpFImybrlNwAosOjYp1j7xoxk=;
 b=tUgdGYuZZ2TKn69bdUr6ntcxYvEBoVoAt7Nnz0HWexHSFNjUPNX/4W06omVKBC3dpp
 +aJoZMtFquA9PX6ZUBTCz2HMF84w/akIpSObjIzxm2hzVRoaA5V7g7oYvSJbsL3pNhS6
 wQyiHyIVKQriQRXCo0P85V9wp/IgYraRC3yuT9tOg5YbAqNeNR2U0quEyABGMfA2Z5PT
 YFySbSGbARo78aCXaPVXVAOAtUHMBhcr6utG8u7kaA59SIQ0lPgTOZnLmWxuS/csJhM9
 TXaJDQVLLJBkEK6P8St0vg3BQUMJSWzGBC+xj16BgwP7GvjX+Th4jrsVH82EA4LrADdI
 8ImQ==
X-Gm-Message-State: AB4q+uF/pNVrcl75jnlMvZZQued5RJse7geZHkvT5nxPDhN0LIJeWnCQ
 OU41+yZJuicY6RVlJu7lXaYOTBHDgmjzDDkgLy+Un4qZppz8Mk0/9b1FBAYu0ALVqJM=
X-Gm-Gg: AZFdTZecI2gA6s4HC18c5/r8SFyou/rwTF7tGsPHE7ZYVA29i7sDe4SGRR/yiyEn99h
 C+q16NGn1LHJFAyFDTkJsPOLkTqVc0uiA86umhoOyt00fDOZWEaFYXMCoH8yj3x8xEAUuR27NUP
 1A5DoD+a3W+7JxS0F/vqrY2HccPlB1yqWzauVE3EzNj3zO9zY75KgxSj5vLYmTJ79CQdMx7m45o
 FpL7XqWllu+1iwhNASitQTEmrhaW0cv6kk/o5LWsPG3K1BEjWQ0J44sE27dYaa3/n1fhDPSVuWG
 /37GQEQHFVoXrEowZmhzAN7/UvEuaNGZEwg9w5jTr36MIhb+4d/ga0yj/GB+P4mM+4o018RFsWq
 q3tE68Amc3Hgnx0vmeftuP1NmMRN12Xlq5qEy1bmhGsoyKci1Hj6Si3EknE+WtsEJzzqieKO7Ej
 oqK0OcWi0kzjwTnOfGQAzdoWlSPllVYiJEpynzjviqPcXUlR0GhbOpaLj4Wct3WgJJ6NvnAbMTz
 pXsrQcB2/6Bq7wGs9o0xyr6kZEmyvvI4kavR/XvI99HeJi+zh3gEBe1g7wISgW9G5FFAd3BpV/v
 FAxMcM9ewps66i6z6V93zY1crCCs7sfZHVYIGa9RcgV+10QbMNSZPglhmtcdMuzdmlABGVXsjGy
 7kUy2KB/FKNedV6Kw337YZBmG332tli1Go5Gt8LB0RzmJBUzLiuFz0/6C1W5Yf+sOg+NsscOy0v
 94d5aqM7nNnhevVURWdw/vQ8vVM63FsipgQJpDLgzG3hQ4Cjnz4/I=
X-Received: by 2002:a05:6820:c7cc:b0:71d:3550:7536 with SMTP id
 006d021491bc7-72a29830823mr2069801eaf.60.1797631001111; 
 Fri, 18 Dec 2026 13:56:41 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:40 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: JJLIU0@nuvoton.com, Jim Liu <jim.t90615@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot@lists.u-boot-project.org
In-Reply-To: <20261209051805.3428411-1-JJLIU0@nuvoton.com>
References: <20261209051805.3428411-1-JJLIU0@nuvoton.com>
Subject: Re: [PATCH] arm: dts: npcm8xx: Add PCIe root complex node
Message-Id: <179763100052.1640626.5199344182719104932.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:40 -0600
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

On Wed, 09 Dec 2026 13:18:05 +0800, Jim Liu wrote:

> Add the PCIe root complex node to the NPCM8xx common dtsi, disabled by
> default, and enable it on the NPCM845 EVB with the PERST# GPIO
> (GPIO120), a DMA window covering DRAM and a Gen2 link speed.
> 
> 

Applied to u-boot/next, thanks!

[1/1] arm: dts: npcm8xx: Add PCIe root complex node
      commit: fb7dab793ebd0cca5a467a512075d535943ff555
-- 
Tom


