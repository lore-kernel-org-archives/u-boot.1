Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35802606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 04:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aYmVzghL;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=STVjrFXl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1381685C21;
	Thu,  3 Dec 2026 04:08:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1KHkwSZ9pviK; Thu,  3 Dec 2026 04:08:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8EC285A1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796270917;
	b=OTudfBHVqh1zQiwfTnKFl7KUu3r4i5ir7Ucg6XjVlmNRYf3w6N8onsNKJp9aFA7PD+67
	 p+SI4chbLVxgdiesO4vVHmLhljt2GPAMvJbb8jsvXkFZvOCUttudd09t/JrncDpT0bp9N
	 WpB8xuLQBRnGpPur3wBsK7n1ls2+w11tPF6uSbSb1ah7CrJRXMOP0Zlu5Jwz36XDn1xdT
	 gfT35ZpuCsGSZSO0HCgef/+gicQOuOBqvqDhiobN3yGmEiM4Kyqn86IFsvwbycZ7/nbBG
	 tQkDOKrgfHqu6wH4wvMPivzGceMZ4NOVXFsd/8UdNZDJgyEHx/DLbEmQFz8hp4xI5Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796270917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UEh4YciR/yWjH/3878G5ewsXWc6Tr1Co3nFFhVdFWNY=;
	b=U2LXeOX7tlD0MhX55FqcdrbAlbg9zjBMt/bj+0d+B6f+7zHIJksYuSlTINHkwPwW1Eao
	 ra0SIe0IAAk8mpBHIZpHOPe/hSBYFNgpDZIyjR4S+yW+hOwUvI1Alz9eEca+BoGi0Ybqe
	 cvkCQtYdYoRoNqPUekhcTPZYrGogS27F2ShGJTmNksMxLu1iRlWf5lNDqfS0y92IENr80
	 bx/kOpDPqtY4kugRh9Htiy2DIgmzTy2Ym54YoUARRwnRlmzadg4hwsW6YreQ/Gxx4KdNg
	 S+UjNCUKQqc44UaOV7mirs4bmAvtr9oDOebRpp7bB6Vqw7ZHs5xBBqj1NNibUVot3oQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796270917;
	bh=UEh4YciR/yWjH/3878G5ewsXWc6Tr1Co3nFFhVdFWNY=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aYmVzghLcH0FA10cD9LIj0vc3a6gk4uAXwe3X2qCPdMKf6306u+I73VFXu4V+jfqR
	 3eXJ29V5DKWQoZ9NCFaTUkXiJU9o77/EwXrATkIlEyEL7NqQwNq+ssOE6TL+CPQKvl
	 KmHNOopuuU+cKaEQz0oC89oDhVKUiZHTKRMtasjMsctjwaAKsogT6OZ9W1gA+VnM5E
	 ArzG40TLLf9Vb5Q/Z3k4TH4XuKisGTFCVaLIMFSkQj8OcPaOwZ/aCpSp8KTmC4i96y
	 YSYN+HqEBGXC1iOE0M4113R+xwMyb3ITOP2k1teVtVXoNoBuTD76vq5vSSwhCqf+Y+
	 XaNj8MOz2XqFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8EC285A1A;
	Thu,  3 Dec 2026 04:08:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CA4172C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:08:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BC373400DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:08:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZ0oJFmIsh7q for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 04:08:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 37FE44009D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=STVjrFXl
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 37FE44009D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:08:33 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 7773B847DF; Thu,  3 Dec 2026 05:08:30 +0100 (CET)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 37B4A846F7
 for <u-boot@lists.denx.de>; Thu,  3 Dec 2026 05:08:23 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=hs@nabladev.com
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 28CE810AE9F; Thu, 03 Dec 2026 05:08:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796270898;
 h=from:subject:date:message-id:to:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=UEh4YciR/yWjH/3878G5ewsXWc6Tr1Co3nFFhVdFWNY=;
 b=STVjrFXlhT2AMmFSzxzsNgZWmGTRMHVNSN/fAKQAKovm44P9zTYxE66OHVpySkNTdmGk4F
 30ytn/zB4vS+1Hp2wrehrcwUPuopbH/u04TcmgqsBjTEnIMhsJe5c6B5j8DW0hHu12/Tbb
 kJbq7ajJ39gB/k1wA4TRQT4Pziq0T+CSvPvjzZXxWq2ohL2li9nZSbrybJmOL4HKCUf4rc
 qZWovR1rxPLRFHGNIP7X7v5L0xhuJwyqQuU+IgAM2m9ZySBjaM0wb6cqrRosNFAtB1Opb0
 x408meyUatNBvLfDjOym7NglwZy8FvCOsPDocDYzHBJjLo3XMM0wiLIIX7OLQA==
Message-ID: <1cccb7a6-255c-c28e-9e4a-465434213c4b@nabladev.com>
Date: Thu, 3 Dec 2026 05:08:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: Possible infinite loop and out-of-bounds read:
 dhcp6_parse_ia_options omits 4-byte option header advance and IAADDR length
 check
Content-Language: en-US
To: Quentin Schulz <quentin.schulz@cherry.de>,
 Blake Jiang <blake970612@gmail.com>, u-boot@lists.denx.de
References: <CALA4Ncvc83hceqpdOknKXT5y1aTt2Uq5fjCbnCaQ7tVDOj-7+A@mail.gmail.com>
 <9e8236fc-5e5a-45f3-83ce-908a0b46e0af@cherry.de>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <9e8236fc-5e5a-45f3-83ce-908a0b46e0af@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

On 02.12.26 12:06, Quentin Schulz wrote:
> 
> 
> On 11/30/26 12:43 PM, Blake Jiang wrote:
>> You don't often get email from blake970612@gmail.com. Learn why this is 
>> important<https://aka.ms/LearnAboutSenderIdentification>
>> Possible infinite loop and out-of-bounds read: dhcp6_parse_ia_options omits 4-byte option header 
>> advance and IAADDR length check
>> Description
>>
>> In net/dhcpv6.c (commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d, also in v2027.01-rc3), 
>> dhcp6_parse_ia_options initializes ia_option_hdr once outside the while loop (:270), never updates 
>> ia_option_hdr inside the loop (:276 repeatedly switches on the first sub-option’s option_id), 
>> advances ia_option_ptr by ntohs(...->option_len) without adding sizeof(struct dhcp6_option_hdr) (4 
>> bytes, :293), uses sizeof(struct dhcp6_hdr) instead of sizeof(struct dhcp6_option_hdr) (:280, 
>> 285), and reads 16 bytes for DHCP6_OPTION_IAADDR without checking sub-option length:
>>
>> // dhcp6_parse_ia_options, net/dhcpv6.c:266-295
>> static void dhcp6_parse_ia_options(struct dhcp6_option_hdr *ia_ptr, uchar *ia_option_ptr)
>> {
>>          struct dhcp6_option_hdr *ia_option_hdr;
>>
>>          ia_option_hdr = (struct dhcp6_option_hdr *)ia_option_ptr;
>>
>>          while (ia_option_ptr < ((uchar *)ia_ptr + ntohs(ia_ptr->option_len))) {
>>                  switch (ntohs(ia_option_hdr->option_id)) {
>>                  case DHCP6_OPTION_IAADDR:
>>                          sm_params.rx_status.ia_addr_found = true;
>>                          net_copy_ip6(&sm_params.rx_status.ia_addr_ipv6,
>>                                       (ia_option_ptr + sizeof(struct dhcp6_hdr)));
>>                          debug("DHCP6_OPTION_IAADDR FOUND\n");
>>                          break;
>> ...
>>                  }
>>
>>                  ia_option_ptr += ntohs(((struct dhcp6_option_hdr *)ia_option_ptr)->option_len);
>>          }
>> }
>>
>>
>> When a DHCPv6 Advertise or Reply packet contains an IA_NA or IA_TA option encapsulating any 
>> sub-option with option_len == 0, ia_option_ptr += 0 never advances and dhcp6_parse_ia_options 
>> spins forever during network boot.
>>
>> By contrast, the outer option loop in dhcp6_parse_options (net/dhcpv6.c:319-326, 368) advances by 
>> sizeof(struct dhcp6_option_hdr) + option_len (note :320 also writes sizeof(struct dhcp6_hdr) where 
>> struct dhcp6_option_hdr is 4 bytes) and checks option_ptr + option_len > rx_pkt + len.
>>
>> Reproduction
>>
>> Environment: macOS 27.2.0 (arm64), Apple clang 21.0.0 (clang-2100.3.34.2).
>>
>> Built a standalone harness lifting dhcp6_parse_ia_options (net/dhcpv6.c:266-295) and passed an 
>> IA_NA option containing a 4-byte sub-option with option_len = 0:
>>
>> clang -O0 -g standalone.c -o repro && ./repro
>>
>>
>> The process hung indefinitely (> 2.0s timeout) because ia_option_ptr += 0 never progressed. 
>> Updating ia_option_hdr on each iteration and advancing by sizeof(struct dhcp6_option_hdr) + 
>> sub_len with bounds checks completed immediately (0.00s).
>>
>> Suggested fix
>>
> 
> If you have a fix, send it in the proper format, c.f. 
> https://docs.u-boot-project.org/en/latest/develop/sending_patches.html

and please use the correct u-boot mailinglist:

U-Boot Mailing List <u-boot@lists.u-boot-project.org>

the denx one is obsolete, thanks!

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
