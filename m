Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0971606A682
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 17:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cYKX+lfk;
	dkim=pass (2048-bit key, unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=a8PqN28B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A723380E70;
	Fri,  4 Dec 2026 17:24:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mT-0K2BDkwKs; Fri,  4 Dec 2026 17:24:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5EF9A80E45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796405093;
	b=eiAt/fuG2C0P904+cu3aJH/QiF/2PZGyHHvK7RbF1pJHpj+8DE0VCa9j09xBvB+hV8Lv
	 /+1bbZFZxJXdiDV5z6lfFumMWRarsce4Ew8R9KNJQmhk2mGYHubJga47gZQxVTAzq91Gs
	 aUaPwcTW02Otm4MEMUKzMUKIeJG/FmVv2eL5as8S6e39z5EHEgjs7oqNw769tRKj4ahj9
	 PsyFk8WrHWTrJhjJzuJWeGPNpSboeRZJFtuo6goj+EC+NZ7drWmgRs1UzrvO8b2Trnw5B
	 +nzSk9AcEWcpglj1J/eZQpDTOOGK4nKKPj84fn8dBEcE48NkW4k+GhXcuSuzKkdc25g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796405093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VM7UWCoYgoiEOwTQVVgIxXiN1F69SRs9f+qHJybASkw=;
	b=mSHzUwMoie0VvuVn9BdFE/Zufyc1I5vQn8fGcmV/Q8aJzO+g3+b3h4qbc7CHitVaUIil
	 fCOJJkqnF7+jneTbQnVgWiOu9uvk+0TZ9W1FTPcRbbatfIa9ps+Y/Zr3TmEPbtMfXjjg4
	 7jNJnlhNrRwmeMhDsATYT86XIH5TLEbfI31lBpBqP3L7Zt/sHixArV96/81zZ7QXmWaX7
	 UqjZbiHZiR5AxTmvJZ1VMsLdJKHxXqLZepa9xnRuxXLBq5onSJFixSebRmI9i2S4yvAj7
	 W6QflI2HPpA4ADR+1Rs2F343qkvsEHKNyvIMQQDBHApAqIXfEDgy80EMswxc18NSEtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=a8PqN28B;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796405093;
	bh=VM7UWCoYgoiEOwTQVVgIxXiN1F69SRs9f+qHJybASkw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cYKX+lfkkvizebv04O80Q2/cec3XyrFUuBz2xngUXRXhhHqtsmU21FAc/jhOFJbpP
	 NbsWKgIjutHQnzGs6R9WnjNVr4x589yNxlxHUB956YR34w9OodNxWRIKblDTOCahrM
	 VPL81INCCgCUVBcJBb8hQcXcIjJwQpKrIqushm6igsFT0JYujUUBTGjlBKXkL/F5FS
	 DXam3feXc1qQ0KiHRGlaa7s1ykDHl4nneQXGjs0PReGMwDpalvIJUTEbbprBe6hN4I
	 G3z6dFb8vxu8xz/Xy2w10QZFFVO7AbZFYP2YiNLyXzgcs1nsSRcetQZD8D9QlnhNw2
	 8H6wC/40/7S8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EF9A80E45;
	Fri,  4 Dec 2026 17:24:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C3A8EBF4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:24:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9981805AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:24:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Os-lHsZ-NKtX for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:24:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5723E80E42
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:38e0::bc0a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:38e0::bc0a; helo=smtp-bc0a.mail.infomaniak.ch;
 envelope-from=u-boot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=a8PqN28B
Received: from smtp-bc0a.mail.infomaniak.ch (smtp-bc0a.mail.infomaniak.ch
 [IPv6:2001:1600:19:38e0::bc0a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5723E80E42
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:24:48 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:4:17::246c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgyzc6ZkBzybR
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:24:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796405084;
 bh=VM7UWCoYgoiEOwTQVVgIxXiN1F69SRs9f+qHJybASkw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=a8PqN28Bxbfi6wW0HzY0RCsaN0V8gy6/TaKHxOkenwsTotR9XPnDIxCa67P1GkjNZ
 7tC24CxDDPjzdvBPuwNL9SctkxAGuYzLb9MiFWPRisU1SGN2MVk/bkHyuDmPylYyCu
 KYp7pKbxAZMb0AmrPYncFo9i6MEz3MAs/PhkuY5yADyXroYtiZViIunx4gxoPI53ds
 cOU2rxnzZ5SsZxXseH/SRUzOL95ERcgzWSZuNs48DZ/Tim4vci3cvO3xsqPgjIfHxv
 NgcFlygQ8Syl4VAb3vW4Nyk/ZImxnvVmlUD04MTk6ywiZbJzTRb/IfoTZH6bpYmLk9
 UcwADx2TL4Cww==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgyzb1Pfczmvk; Fri,  4 Dec 2026 18:24:43 +0100 (CET)
Message-ID: <c059b590-88a9-4eca-9fa5-231b1006fb76@0leil.net>
Date: Fri, 4 Dec 2026 18:24:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] rockchip: Use one memory layout for the default
 load addresses
To: Alexey Charkov <alchark@flipper.net>, Jonas Karlman <jonas@kwiboo.se>,
 u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
Cc: Tom Rini <trini@konsulko.com>
References: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
 <CAKTNdwFiLosr+8DiXpsvLkVu77hgGC1VUcmBbcp9CGCK58qAnw@mail.gmail.com>
 <CAKTNdwG_6TOtGhgm7TbfLT=wf9HU76acdGzvGLABgXAKeQ+mvQ@mail.gmail.com>
 <CAKTNdwGxsfn3jE+Bp87p5nai+aSFsAiEC_3HvcBnPWNx7OGN-Q@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <CAKTNdwGxsfn3jE+Bp87p5nai+aSFsAiEC_3HvcBnPWNx7OGN-Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 5:40 PM, Alexey Charkov wrote:
> Hi Quentin,
> 
> On Sun, Nov 22, 2026 at 10:27 PM Alexey Charkov <alchark@flipper.net> wrote:
>>
>> On Mon, Nov 9, 2026 at 6:10 PM Alexey Charkov <alchark@flipper.net> wrote:
>>>
>>> On Fri, Oct 23, 2026 at 6:36 PM Alexey Charkov <alchark@flipper.net> wrote:
>>>>
>>>> v1 moved SYS_LOAD_ADDR on RK3576 only. As Jonas pointed out, the other
>>>> SoCs using ROCKCHIP_COMMON_STACK_ADDR share the same DRAM layout, so this
>>>> version gives all of them a common SYS_LOAD_ADDR default, and applies the
>>>> same treatment to the default environment, which so far came in three
>>>> different variants.
>>>>
>>>> The resulting layout, as offsets from the start of DRAM:
>>>>
>>>>    0x00000000  SPL, then TF-A from 0x40000 (first 2 MiB reserved)
>>>>    0x00200000  SPL: RAM boot FIT (SPL_LOAD_FIT_ADDRESS)
>>>>                U-Boot: scriptaddr, pxefile_addr_r, fdt_addr_r,
>>>>                        fdtoverlay_addr_r
>>>>    0x00600000  U-Boot: kernel_addr_r
>>>>    0x00800000  SPL: U-Boot proper (TEXT_BASE)
>>>>    0x03b00000  SPL: stack, heap and BSS, up to 0x03f88000
>>>>    0x04000000  SYS_LOAD_ADDR (SPL staging buffer, U-Boot loadaddr)
>>>>    0x05000000  U-Boot: ramdisk_addr_r
>>>>    0x0b000000  U-Boot: kernel_comp_addr_r
>>>>
>>>> SPL stages the data of a GZIP or LZMA compressed FIT image at
>>>> SYS_LOAD_ADDR before unpacking it. On PX30, RK3328 and RK3399 the old
>>>> 0x800800 has sat inside U-Boot proper since TEXT_BASE moved to 8 MiB, so
>>>> enabling SPL_GZIP or SPL_LZMA there makes SPL unpack U-Boot over its own
>>>> input. Elsewhere, the old values cap a RAM boot FIT at 6-10 MiB. 64 MiB
>>>> is the first round address above SPL's own memory, which already caps a
>>>> RAM boot FIT at some 57 MiB, and still leaves room to stage into on RK3506
>>>> boards with 128 MiB of DRAM.
>>>>
>>>> The environment layout keeps everything up to the ramdisk below U-Boot
>>>> proper relocated to the top of 128 MiB of DRAM, and keeps loadaddr out of
>>>> the windows the other addresses need. On larger boards that trades some
>>>> headroom: 74 MiB for the kernel in bootstd flows, which never use
>>>> loadaddr, and 96 MiB for the ramdisk, where most SoCs had 128 MiB and
>>>> unlimited respectively. As far as I can tell, this is the only way to
>>>> make the layout uniform across every board with the common memory
>>>> layout, the small RK3506 ones included. I'd like to follow up with an RFC
>>>> series that sizes the load windows at runtime from the available DRAM,
>>>> so that boards with more memory can again afford larger images.
>>>>
>>>> OP-TEE, when present, is a FIT loadable that SPL places at its link
>>>> address: 768 MiB into DRAM for upstream OP-TEE, clear of everything above,
>>>> and 132 MiB for the rkbin binaries, which the default environment does not
>>>> account for, as before. The SPL staging buffer cannot reach either, since
>>>> in the FITs binman generates the only compressed image, U-Boot proper (or
>>>> the kernel, with the Falcon mode series [1]), loads before any TEE.
>>>>
>>>> Tested with buildman on all 156 Rockchip boards, and on Flipper One rev.
>>>> F0B1C2 and F0B0C1 (RK3576), RAM booting from maskrom: BLS boot of a
>>>> compressed kernel through booti, a zstd compressed U-Boot proper, and
>>>> Falcon mode [1] with a zstd compressed kernel, both staged at
>>>> SYS_LOAD_ADDR.
>>>>
>>>> CI for this series: https://eur02.safelinks.protection.outlook.com/?url=https%3A%2F%2Fgit.u-boot-project.org%2Fu-boot%2Fcontributors%2Falchark%2Fu-boot%2F-%2Fpipelines%2F1708&data=05%7C02%7Cquentin.schulz%40cherry.de%7Cff35d93f88f240cf1ed608df52254e00%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639319992319720485%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=W0zK5meuWn%2F9nY0kjC%2Foiu%2FK5W2y38oNH9HqimC%2FzvM%3D&reserved=0
>>>>
>>>> [1] https://eur02.safelinks.protection.outlook.com/?url=https%3A%2F%2Fpatch.msgid.link%2F20260731-atf-falcon-v2-0-acb97c172993%40flipper.net&data=05%7C02%7Cquentin.schulz%40cherry.de%7Cff35d93f88f240cf1ed608df52254e00%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639319992319745425%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=hi66d%2B4E%2Bkk0A%2BPtRHlhcvvL59vLVirBc9%2FNNdzIdoA%3D&reserved=0
>>>>
>>>> Signed-off-by: Alexey Charkov <alchark@flipper.net>
>>>> ---
>>>> Changes in v2:
>>>> - Set SYS_LOAD_ADDR from a Kconfig default for every SoC with the common
>>>>    memory layout, instead of in each defconfig (Jonas)
>>>> - Move it to 64 MiB into DRAM (0x44000000 on RK3576, was 0x48000000)
>>>> - Add a shared default env memory layout for the same SoCs
>>>> - Link to v1: https://eur02.safelinks.protection.outlook.com/?url=https%3A%2F%2Fpatch.msgid.link%2F20261021-rk3576-load-addr-v1-1-2b38b39044ac%40flipper.net&data=05%7C02%7Cquentin.schulz%40cherry.de%7Cff35d93f88f240cf1ed608df52254e00%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639319992319769335%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=5S1DPNcw5d90PBBZ5BFM%2ByCVfccyT7dZ4H6roUvAkDk%3D&reserved=0
>>>>
>>>> ---
>>>> Alexey Charkov (3):
>>>>        rockchip: Use a common SYS_LOAD_ADDR clear of SPL and the RAM boot FIT
>>>>        rockchip: Define the env memory layout before rockchip-common.h
>>>>        rockchip: Share one default env memory layout between common-stack SoCs
>>>
>>> Quentin, could you please give this series a look? It touches quite a
>>> few files, so it would be great to have it merged (if it looks okay)
>>> to minimize future conflicts.
>>>
>>> Jonas, your thoughts would be very much appreciated, too, given your
>>> extensive experience with all the different Rockchip SoCs.
>>
>> Gentle ping. It's been a month with no reaction to this series, and it
>> would be great to get merged in order to unblock the other updates
>> I've been doing, starting with SPL decompression. As it is, a lot of
>> boards would fail to boot with decompression enabled due to overlaps
>> in the memory layout, which this series removes.
> 
> Another gentle ping :) WDYT?
> 
> I'd like to get this merged first before I rework my decompression and
> Falcon mode series on top - that would reduce the churn somewhat.
> 

I had your series opened yesterday, and got carried away by the series 
around support for OpenSSL engines and providers. Then got carried away 
by many tests in CI being skipped (and the CI being very weird). I will 
work a bit more on the OpenSSL providers thing next week, specifically 
testing it doesn't break anything (and works with providers) for all 
major distributions, and then I'll finally have some time to review 
patches again (and yours is still open in my mail client so it'll likely 
be first :) ). Ping again if nothing happens before Friday next week 
(short week here next week).

Cheers,
Quentin
