Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B35E606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 07:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BMR4muQc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=OGEROjxY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73DE7403F5;
	Wed, 30 Dec 2026 07:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2zb3bpO5krRI; Wed, 30 Dec 2026 07:37:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6384D403FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798616237;
	b=TXyu0tJGkGbWN399Yy8r37SiVbR3/m/f0LVpC7eNle6TtCP/NoQd0OXwpKYcGhAlbC/n
	 7fwUdX8/xetzpQdoHYGVmJ4P8B8YyhDj9dXolA9bpNBwH5onlJHAlWoZnqs5M0CVZwavU
	 gFbBfgStaVyWDlr60hQA/6YFyDJL/zdtqC+MkyUUghXyq0L4S1c4y0Yhd/WEKchcI460Y
	 5xd+9ClSWv3fpFfNX/cnndc+S/kxzO7sAiaiGFbI836157dXaUK11dBA2vEyLxYyP7vS1
	 UhWtCA+yFKTIUIvOUQnI0xe8/Qa4XzVSn1d/PDAW8AxdCEODCdx/Bn3Svc7i4aFLMNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798616237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kN9TA2WDZOmoFTTV2B7KX/KF+/EWj+kKJHaRgyZICB8=;
	b=q//2lD+P0SevFZjOm7tHZgI7HP5ZJlROmRfOVWbGPFm5YfUC0+3AlWdqlHGrFUvCWsJz
	 2EhlH+GrjG5alBX888BZ03S82xY+vXUahQGTd19s1NZZUljXz9KFXUEOfGk4oMamjry8z
	 GwxB+/tcuaKtJ8Ox1o8FJCIgHXcnOWnj/AKfjpPty5FOF7JjVe2KxjGNyoFcWAnZ6kGJO
	 8p69spBJBtu+LdqfDhXba4qsp1J9BDIhk+cO6NR/OV96TUoplbqpZHGhKHQRiFyHs1GGa
	 mFb8E2nsdmyOMwEn8lZHxZkNpLWmUonNARCsyhseuZuST7sB745O0wmGBzADKiMIi8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798616237;
	bh=kN9TA2WDZOmoFTTV2B7KX/KF+/EWj+kKJHaRgyZICB8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BMR4muQc/Fyk8/BdCpw0w/+2k2GJhnNjaWXLZR/8/suezbHjOepE5RGVswGJRRnKM
	 JCkrhKQ3YEtXYU7gNoHxOZOOjofRvmOQ1I7jLant50o27Pfg0c/GdT5kiD3cXxpm8W
	 kgaSgonaNons5u8Pb0CAFj4q3ItZuLTOuu34xJkQ1jepnD9EolQHSB9kaiR9vV+IbM
	 gRbUxaBJn809f6l/bl238HSzmZ1DL+k7XCQnSUqPz5sFZ5VAwCwbly6gedRqugEC97
	 YFooX6qeefJdjJdOih4S7wgn8lJqTiJ1xL+hjp1/jxD8QJ9Ct8s5oZE5bc74MQxL9J
	 fwj5Y8Y5DPmyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6384D403FF;
	Wed, 30 Dec 2026 07:37:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DDCD43
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:37:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0AF3B6068F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:37:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N4Ru87eB9fcK for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 07:37:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C800E605D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 86434 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 30 Dec 2026 07:37:14 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=OGEROjxY
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.wgdmzr9g6dqb8q8=qd9aa7t4v2f3=dg2dpa389pnatl@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C800E605D2
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798529821; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=kN9TA2WDZOmoFTTV2B7KX/KF+/EWj+kKJHaRgyZICB8=;
 b=OGEROjxYgjfOAcSnmhkzNtLOEwo/l+juiUQMcsFlSdv3Ml1kpmGA2QTWwsPs09HNwdqWi
 3ytcX8ZjoFew6Ae8QkICMO5tZIWritz3KqObRsZqpcCCvLMBH7Sah46F5N12NKHktj9OLVk
 teIoNzBvLkBvVR1lXySY9IuVoEELpVJe1L8qUEvJ66GM5y48sjUgEUPf7tSKP999G2mZkIb
 GHia4zfKC0PBYe9jsN4uUQaReFrpMPBFYfHInCIrL78DxGfoAY0bcLaVMgc12oO2pvHDuYa
 KPgFXy/j78MD59N4h+gABA6fLx/q/xgIb+ueQm5Aj47cknVO7rnYYo9lBxAw==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xiRkz-FnQW0hQ1fKW-ri4y; Tue, 29 Dec 2026 07:36:30 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 13:06:20 +0530
Message-Id: <DNX1LIR49AYQ.2VNS6IYUH814F@vominov.com>
From: "Anshul Dalal" <anshul@vominov.com>
To: "Aksh Garg" <a-garg7@ti.com>, "Anshul Dalal" <anshul@vominov.com>
Cc: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
Subject: Re: [PATCH 3/3] doc: dfu_pci: Add documentation for DFU over PCI at
 U-Boot proper
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-4-a-garg7@ti.com>
 <179844583771.837140.17586265535252817646.b4-review@b4>
 <64dc2a0f-cadc-4ece-84bc-eaf2b1c14cf0@ti.com>
In-Reply-To: <64dc2a0f-cadc-4ece-84bc-eaf2b1c14cf0@ti.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sL2err3Dqt
X-smtpcorp-track: ygTvhA1fNDeA.nkdqfLlTf1qN.YBILXwodC9o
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
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 28, 2026 at 4:16 PM IST, Aksh Garg wrote:
>
>
> On 28/12/26 13:47, Anshul Dalal wrote:
>> On Tue, 22 Dec 2026 17:46:51 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>>> diff --git a/doc/usage/dfu_pci.rst b/doc/usage/dfu_pci.rst
>>> new file mode 100644
>>> index 00000000000..04ac401f935
>>> --- /dev/null
>>> +++ b/doc/usage/dfu_pci.rst
>>> @@ -0,0 +1,240 @@
>>> [ ... skip 229 lines ... ]
>>> +
>>> +   # Enable memory access on the endpoint
>>> +   setpci -s 0000:01:00.0 COMMAND=3D0x02
>>> +
>>> +   # Retrieve the BAR address of the endpoint
>>> +   bar_address=3D"0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=3D=
$1; ram=3D($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [=
0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
>>=20
>> I don't have a PCI enabled device to test but this script seems quite tu=
rse. You
>> can just list out the steps to get the bar_address in a comment.
>>=20
>
> I have borrowed this script from=20
> https://github.com/u-boot/u-boot/blob/main/doc/board/ti/j784s4_evm.rst?pl=
ain=3D1#L513
>
> This just returns the BAR address of the BAR0 of the endpoint to
> bar_address, which is later used directly in "sudo ./pcie_dfu_util=20
> $bar_address ... ...".

The script might be fine, I just wanted to make sure it's valid for other S=
oCs
too.

>
> Should I just remove this script from the doc, or add more info in the
> comment above this?

Yeah, that would be better. Thanks!

>
>> Else, the docs look good to me.
>>=20
>> Reviewed-by: Anshul Dalal <anshul@vominov.com>
>>=20

