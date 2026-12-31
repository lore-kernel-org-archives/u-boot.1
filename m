Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BAC606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DS04uUv5;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tBig0VoF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B30B40608;
	Thu, 31 Dec 2026 14:54:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UQde1RYwR1qw; Thu, 31 Dec 2026 14:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1DA5B40422
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798728839;
	b=gIkqyVMmqqxXANKX06ZHM+qjPppoNW5Q1CVWCDkjmOXGXgTd9vHRJeefQXJXbFA4BPSR
	 jn5qY6WErh/Visf4LcgfJZKFZBOpq6tfMyQfONxpt1MI+bUvKNDIOcULjT/Y63j5KupcQ
	 oaoagxqJ3+DfYZJbxwCWvH5AT1BSnA7wezdr1myi9kxuEP5nkBF4Dyn0l+33x9a5dRa/0
	 YzGfwMeS0UlWERhaAHt3/Zbuoc0b4ZI2DfqtZA0YZn2ywnHrWR7BIZTZevuOXDMwkR8I+
	 i+JJ/jzbGFd4W+xOBPu7/1tcjqvrKL2O2t4dN3C0zMVWxUWEKFjq053dwnzYkdLo7CA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Jd1Xm8fun+e7nX/clM86v+gE/DGyiU3lLyHbrM52vrc=;
	b=MasEB/XpnGjdGiHoRGOpW8Zn0DDwfEvJ1l3wqKf7+AgGtU9CZ0seE6qVXX9UevBWqTkD
	 xMNoMZyI1osTGu1GQBu+ujB+5I6b1ywU2Usxj2K24kgD3ui0UeM7dPB0bFQP92YF0ONdt
	 P1AfoOZ6NUzhFAOyKWhuXLTZD7D50MnSP83k61whMh6pNCLRgSHrdqMgr6ZQA4YO0uUkj
	 cqM53SPNMN6pB2iSr11Ei0ijVMigSMmWoORJ44FmMAmQOePXZzrAuWpeWYh+jMA+p2z4n
	 mv3xK5TITlqZmT/9XERjBNL+pWqbrbN2Nu+yPWZuSChF5kzpBwPPodcHJ6mVa04z/QQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798728839;
	bh=Jd1Xm8fun+e7nX/clM86v+gE/DGyiU3lLyHbrM52vrc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DS04uUv5TS4iFGkHo4hDoOnb/yDYa/Ci/CBwnGRPLBHqCP8q0KHEcEb1KmRRNuSV7
	 1ISmYZWbzVxwj6m1acRySq/OpmYCuixqMYhdrM5XEmduc6VQwGJFYwxJMzSkf4gH8z
	 Ngf3sT5GX0De7nCCOcIfMtPfqZCX+DNwy85YY9PuCWclQyFVbs/KPr1OB2Y+suZElz
	 NBVwoslnxDD6dbuIhdilJseQTffwk84tekJn4GdQUCHKhmk8ZrBHNxpHVsiyAtCKjs
	 R5KS1wap8Votr0oxgSM0JIZonTwPyma4V1vkwTtkfoWeuntXBnQIPgEy/kOFR74DBz
	 DZUs2OuPxP9QQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DA5B40422;
	Thu, 31 Dec 2026 14:53:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D549448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:53:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8369080B99
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:53:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l9C_71L-5OI5 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7CAF180B9C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=tBig0VoF
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7CAF180B9C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:53:54 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0VM25p5pzMljs;
 Thu, 31 Dec 2026 15:53:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798728830;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Jd1Xm8fun+e7nX/clM86v+gE/DGyiU3lLyHbrM52vrc=;
 b=tBig0VoF5aut6RYbFJIBt0DjYaDV61BcrJVs72tWVGhxlX+qwkkpFOoBxMZwPn/vMyNkKp
 UFDElceZ/jIk8ulc2zeJBml7sULPaBOWGjbQ+NHo2+w24sXh25slUIh/A07mwAvFq/Uf1V
 bSv9u6edF7wqqxX64GTLe+9R69x/vNZzQWGDqbj7zp2Rzzv21kt6RCPhknre1DUtAk9JXn
 /ZeLInMyjcSMRaIwFh83jxGifUcbwUyKiwDPU0YR1yb4KpGa/fDB4XI5vnsppScu+ycq4/
 jXiUht9yWo6gFN68FwAnulf+mXKNq2SccgonFcbdokUPzRP8m9s/GCNo9Rlr3w==
Message-ID: <b20fb695-2b91-49f3-99a0-20f2981ecb04@mailbox.org>
Date: Thu, 31 Dec 2026 15:53:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] net: nfs: Remove nfs_send() calls from nfs_pkt_recv()
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-2-marek.vasut+renesas@mailbox.org>
 <d4a02543-aaf9-4003-911a-a3bdf7ad0b22@arm.com>
 <1265c42e-f08f-494e-a601-a3a5898ff740@mailbox.org>
 <04a2de3c-4f8b-4f30-ab77-a27f2b5d0d26@arm.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <04a2de3c-4f8b-4f30-ab77-a27f2b5d0d26@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 874fcdbea8ca19224a3
X-MBO-RS-META: 8ragu646rrj1gfj4ztew9zhweon3jr49
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 3:12 PM, Jerome Forissier wrote:

Hello Jerome,

> On 31/12/2026 14:59, Marek Vasut wrote:
>> On 12/31/26 10:37 AM, Jerome Forissier wrote:
>>> Hi Marek,
>>
>> Hello Jerome,
>>
>>> On Sat, 21 Nov 2026 at 18:01, Marek Vasut wrote:
>>>> +int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
>>>>    {
>>>> +    int local_state = nfs_state;
>>>>        int rlen;
>>>>        int reply;
>>>>    +    if (nfs_state == STATE_UMOUNT_RETRY_REQ)
>>>> +        nfs_state = STATE_UMOUNT_REQ;
>>>
>>> This loses the retry state before the packet is validated.
>>
>> I don't understand, can you please elaborate on this ?
>>
>> Thank you.
> 
> STATE_UMOUNT_RETRY_REQ means that the unmount request was sent as part
> of the NFS-version fallback and that, after a valid unmount reply, the
> client must restart at STATE_PRCLOOKUP_PROG_MOUNT_REQ.
> 
> However, the code changes nfs_state to STATE_UMOUNT_REQ before
> nfs_umountall_reply() has validated the packet. If that function
> returns -NFS_RPC_DROP for whatever reason, the function returns with
> the retry state already lost. When the real unmount reply arrives
> later, it is handled as a normal final unmount, so the version fallback
> is not performed.
> 
> I think both states should be handled by the same switch block, while
> preserving the state until a valid reply is received, for example:
> 
>        case STATE_UMOUNT_RETRY_REQ:
>        case STATE_UMOUNT_REQ:
>                reply = nfs_umountall_reply(pkt, len);
>                if (reply == -NFS_RPC_DROP)
>                        return 0;
> 
>                if (reply == -NFS_RPC_ERR) {
>                        debug("*** ERROR: Cannot umount\n");
>                        net_set_state(NETLOOP_FAIL);
>                        return 0;
>                }
> 
>                if (nfs_state == STATE_UMOUNT_RETRY_REQ) {
>                        nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
>                        return 1;
>                }
>                puts("\ndone\n");
>                net_set_state(nfs_download_state);
>                return 0;
> 
> This also removes the need for local_state and the state change before
> the switch.
> 
> Example of a failing sequence:
> 
> NFS server -> U-Boot: LOOKUP reply: program/version mismatch
> // state = STATE_UMOUNT_RETRY_REQ
> 
> U-Boot -> NFS server: UMOUNT request
> 
> NFS server -> U-Boot: Unrelated or stale RPC packet
> // state changed to STATE_UMOUNT_REQ before validation
> // nfs_umountall_reply() returns -NFS_RPC_DROP
> // retry state has been lost
> 
> NFS server -> U-Boot: Valid UMOUNT reply
> // processed in STATE_UMOUNT_REQ
> // treated as a final unmount
> // version fallback is not started
> 
> With the suggested fix:
> 
> NFS server -> U-Boot: LOOKUP reply: program/version mismatch
> // state = STATE_UMOUNT_RETRY_REQ
> 
> U-Boot -> NFS server: UMOUNT request
> 
> NFS server -> U-Boot: Unrelated or stale RPC packet
> // nfs_umountall_reply() returns -NFS_RPC_DROP
> // state remains STATE_UMOUNT_RETRY_REQ
> 
> NFS server -> U-Boot: Valid UMOUNT reply
> // reply is validated
> // state = STATE_PRCLOOKUP_PROG_MOUNT_REQ
> 
> U-Boot -> NFS server: Portmapper request for fallback NFS version
I will add this to 2/3

diff --git a/net/nfs-common.c b/net/nfs-common.c
index ddad58bf341..05c51a82102 100644
--- a/net/nfs-common.c
+++ b/net/nfs-common.c
@@ -830,13 +830,9 @@ static int nfs_read_reply(uchar *pkt, unsigned int len)

  int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
  {
-       int local_state = nfs_state;
         int rlen;
         int reply;

-       if (nfs_state == STATE_UMOUNT_RETRY_REQ)
-               nfs_state = STATE_UMOUNT_REQ;
-
         switch (nfs_state) {
         case STATE_PRCLOOKUP_PROG_MOUNT_REQ:
                 reply = rpc_lookup_reply(PROG_MOUNT, pkt, len);
@@ -883,6 +879,7 @@ int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
                 nfs_state = STATE_LOOKUP_REQ;
                 return 1;

+       case STATE_UMOUNT_RETRY_REQ:
         case STATE_UMOUNT_REQ:
                 reply = nfs_umountall_reply(pkt, len);
                 if (reply == -NFS_RPC_DROP)
@@ -894,7 +891,7 @@ int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
                         return 0;
                 }

-               if (local_state == STATE_UMOUNT_RETRY_REQ) {
+               if (nfs_state == STATE_UMOUNT_RETRY_REQ) {
                         nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
                         return 1;
                 }

Thanks
