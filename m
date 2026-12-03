Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E30D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 04:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GVHcTBVA;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=GUwNv9t7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E25540903;
	Thu,  3 Dec 2026 04:08:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EmszVCV5C4nV; Thu,  3 Dec 2026 04:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 562474048A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796270934;
	b=n7nTEvypYwnZ+21iJ41ZsXiFLlnJ1CxCeMwJzmn3MysJa11XHhoRQ8eEPAgOTmkhjawB
	 nvv2ILxNH+ZJnjmKVPRndDbvqRBvfoKs5HK2Fkb1KN7Pi7R7RAyGGMDhaXJ2NU+9lybBF
	 bnSS0r+dN+S8vtpii7RWZvWiSEbUQ03FCZB92Es1z4Lg+bkIFML6DGnhukIAu8qWOFijO
	 mCsT3+BV9WtoJQxJKXVFtBMNiY8aa6WwSHoZVG948uTSy1HP/Xt2n1acGo5nFhbc4fon2
	 BSaX7JFQRMrACzvXr1mGGNbMurDaXnaBWwZKWvDMPM5GVU0HdH5Gm/v38BPGsEr7rOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796270934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zIc1zfngBR7/2wcZqi+2FOLfJbAipmZW7yDPO9dtpoI=;
	b=MPD5Kgon63nVLRZbRSe8vZdFsryny0PVblIpt21Am5fHUlvc2TqVew62BfoCXFJQMqIb
	 x5jrZkWkIB/aB0dUMh7eQLr4K6pHLzVzWuTzrToBJ9SrdUKMVf8/ZTejjDYaUnb2q6rTJ
	 Azkee3dQO5XEPyXjJys4symmultxoT6Y0R3dFsiSWwkmRfZ/RfYwa/jyHmHSPPqwo5FDy
	 wM5MkI7aiI/hgDQIKRuugusdLqvo4rR3qZI6bhNwi6i2HRG9glO0mMJ9JBH9p9/o5a1cP
	 TJGM7V/lbTp+1NQoJGM+1XpF8+JBl6Eq2pLz3fGWHslIKX4VLhCTJPRK4swdb8atDcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	spf=fail smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=GUwNv9t7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796270934;
	bh=zIc1zfngBR7/2wcZqi+2FOLfJbAipmZW7yDPO9dtpoI=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GVHcTBVA45GkTTPnCcdHNJBvjFQCrF3SdP6NvNE47+C692eRX5b4CtNTZwIoLSnqS
	 lwRWFsVnuKtg6krjQyvyFGsYbBf6kmocWFdpwgVfjdZZ+SS3TPyJOzbknedfOqCB13
	 jCa20rug1tnm1RsdO9NcZOOC8s5TXCsa2xzyk4UvnkVP7phbOhr3J/MKBM67iVr2jK
	 N7pImT0M+Gfx9666C/FfNYzGNqmxzHEZUnE4XX0nfYxAuSY83j5K9UpHVtVtffdTEU
	 oP3Pu1mR7m82FpqxKmHsPN3y6M5ZD5owqMmW5nuHbok6i1cXoTK1au048Dn15U/dSS
	 1Tn9jxxrF9nvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 562474048A;
	Thu,  3 Dec 2026 04:08:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A71A158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:08:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3C5494047C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:08:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xw8aTFtrMmn6 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 04:08:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E64E34048A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=nabladev.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=GUwNv9t7
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E64E34048A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:08:48 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 1171E847DF; Thu,  3 Dec 2026 05:08:47 +0100 (CET)
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id AC78F846F7
 for <u-boot@lists.denx.de>; Thu,  3 Dec 2026 05:08:39 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=hs@nabladev.com
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 10E89105E06; Thu, 03 Dec 2026 05:08:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796270915;
 h=from:subject:date:message-id:to:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=zIc1zfngBR7/2wcZqi+2FOLfJbAipmZW7yDPO9dtpoI=;
 b=GUwNv9t7j4a1HEdoe5jRnpwFaa7MPj5QiX6fr+3JxEOECkVUsBIMjdKGqkKuFCNTOggcTu
 i3V1AuqsHom4G6g5hrPxXlwcECM/UjTkAqhpmMKdy7MaYPeXa0gporQgYp2MHYzh0JzhAJ
 ofP/rFZZ3u3AD84yGkimkcA7RM0IvvJGq4EP3Xv+ryY800PnWWyi6rSmQz02KK9l3oyNSs
 7odqubI/vb1UD1yJIZrL4HnRrPLV5D4iJpMKIc/UIxLIvuBHhWJryYRBcUTgVohtj7M5O4
 bn2oZQenOpHbXArcH9s7P+shtzDCuvawEoPiOTpV//swLY0Poq7oF+rB/X6t2Q==
Message-ID: <5d2946a2-76f0-3238-a644-1e2bf9857665@nabladev.com>
Date: Thu, 3 Dec 2026 05:08:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: Possible out-of-packet buffer reads: dns_handler,
 dhcp_packet_process_options, and tftp_handler read past received UDP payload
 length
Content-Language: en-US
To: Quentin Schulz <quentin.schulz@cherry.de>,
 Blake Jiang <blake970612@gmail.com>, u-boot@lists.denx.de
References: <CALA4Nctrr7F_W-50jYnKW_Up9k7OcM086_y65V4sTXzgpdvZoQ@mail.gmail.com>
 <8e275e6a-83aa-458a-abe0-0c94e734fa9b@cherry.de>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <8e275e6a-83aa-458a-abe0-0c94e734fa9b@cherry.de>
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
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

On 02.12.26 12:07, Quentin Schulz wrote:
> 
> 
> On 11/30/26 12:43 PM, Blake Jiang wrote:
>> You don't often get email from blake970612@gmail.com. Learn why this is 
>> important<https://aka.ms/LearnAboutSenderIdentification>
>> Possible out-of-packet buffer reads: dns_handler, dhcp_packet_process_options, and tftp_handler 
>> read past received UDP payload length
>> Description
>>
>> In net/dns.c, net/bootp.c, and net/tftp.c (commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d, also 
>> in v2027.01-rc3), three network handlers read past the end of the received UDP payload inside the 
>> static receive packet buffer:
>>
>>    1.  dns_handler (net/dns.c:188-193): Checks &p[12] < e (>= 13 bytes left, i.e. 12-byte RR 
>> header + 1 byte of rdata), advances p += 12, and executes memcpy(&ip_addr, p, 4) BEFORE checking 
>> if (p + dlen <= e) (and without checking dlen == 4 for DNS_A_RECORD), reading up to 3 bytes past e:
>>
>> // dns_handler, net/dns.c:188-194
>> if (found && &p[12] < e) {
>>          dlen = get_unaligned_be16(p+10);
>>          p += 12;
>>          memcpy(&ip_addr, p, 4);
>>          if (p + dlen <= e) {
>>
>>
>>    2.  dhcp_packet_process_options (net/bootp.c:971-985): Computes uchar *end = popt + 
>> BOOTP_HDR_SIZE; instead of bounding end by the actual received UDP payload len passed to 
>> bootp_handler, reading stale RX buffer bytes when a short BOOTP/DHCP packet omits 0xFF (END).
>>
>>    3.  tftp_handler TFTP_OACK "windowsize" (net/tftp.c:528-529, 545, 576-578): Line :528 (if (!len 
>> || pkt[len - 1] != '\0') return;) and loop guard for (i = 0; i + 8 < len; i++) (:545) keep 7-byte 
>> option names in bounds, but "windowsize" is 10 characters (11 bytes including '\0'). When a 
>> TFTP_OACK packet ends with "windowsize\0" at i == len - 11, i + 8 == len - 3 < len enters the 
>> loop, strcasecmp((char *)pkt + i, "windowsize") == 0 matches using the trailing pkt[len - 1] NUL, 
>> and dectoul((char *)pkt + i + 11, NULL) (:578) reads pkt + len past the received packet.
>>
>> Reproduction
>>
>> Found by static analysis and confirmed by reading the code; not measured at runtime.
>>
>> Suggested fix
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
